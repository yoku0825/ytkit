INSTALL = /usr/local

all: 
	@echo "make all is not supported."
	@echo "make fatpack && make fatinstall for fatpacked scripts and"
	@echo "make install for raw bin/ and lib/ scripts."

.PHONY: clean
clean:
	rm -rf extlib fatpack

.PHONY: setup
setup: 
	mkdir -p extlib fatpack
	cpanm App::FatPacker::Simple
	cpanm --installdeps -lextlib .

.PHONY: install
install:
	cp bin/* $(INSTALL)/bin/
	cp -r lib/* $(INSTALL)/share/perl5/

.PHONY: test
test:
	TZ=UTC-9 prove

.PHONY: fatpack
fatpack: setup yt-alter-progress yt-binlog-groupby yt-collect yt-data-dumper yt-healthcheck yt-innostat yt-querytop yt-resource-collector yt-wait-replication yt-print-information yt-extract yt-rename-database yt-config yt-repl-topology yt-bulk-delete yt-heartbeat yt-mdl-checker yt-sandbox yt-admin

fatinstall:
	cp fatpack/* $(INSTALL)/bin

.PHONY: rpmbuild rpm
rpm: rpmbuild
rpmbuild:
	bash build.sh

.PHONY: dpkg
dpkg:
	dpkg-buildpackage -us -uc -b

define fatpack
	cpanm --local-lib=~/perl5 local::lib && eval $$(perl -I ~/perl5/lib/perl5/ -Mlocal::lib)
	rm -rf fatlib
	mkdir -p fatlib
	cd lib && cp --parents $(patsubst lib/%,%,$(filter lib/%.pm,$^)) ../fatlib/
	fatpack-simple bin/$@ -o fatpack/$@ -d fatlib
	rm -r fatlib
endef

MANDATORY_PACKAGE=lib/Ytkit.pm lib/Ytkit/Config.pm lib/Ytkit/MySQLServer.pm lib/Ytkit/Config/File.pm lib/Ytkit/Config/Option.pm lib/Ytkit/IO.pm

yt-alter-progress: bin/yt-alter-progress lib/Ytkit/AlterProgress.pm $(MANDATORY_PACKAGE)
	$(fatpack)

yt-binlog-groupby: bin/yt-binlog-groupby lib/Ytkit/BinlogGroupby.pm lib/Ytkit/GroupbyHelper.pm $(MANDATORY_PACKAGE)
	$(fatpack)

yt-collect: bin/yt-collect lib/Ytkit/Collect.pm $(MANDATORY_PACKAGE)
	$(fatpack)

yt-data-dumper: bin/yt-data-dumper $(MANDATORY_PACKAGE)
	$(fatpack)

yt-healthcheck: bin/yt-healthcheck lib/Ytkit/HealthCheck.pm $(MANDATORY_PACKAGE)
	$(fatpack)

yt-innostat: bin/yt-innostat lib/Ytkit/Collect.pm $(MANDATORY_PACKAGE)
	$(fatpack)

yt-querytop: bin/yt-querytop lib/Ytkit/Collect.pm $(MANDATORY_PACKAGE)
	$(fatpack)

yt-resource-collector: bin/yt-resource-collector lib/Ytkit/Collect.pm lib/Ytkit/ResourceCollector.pm $(MANDATORY_PACKAGE)
	$(fatpack)

yt-wait-replication: bin/yt-wait-replication lib/Ytkit/WaitReplication.pm lib/Ytkit/HealthCheck.pm $(MANDATORY_PACKAGE)
	$(fatpack)

yt-print-information: bin/yt-print-information $(MANDATORY_PACKAGE)
	$(fatpack)

yt-extract: bin/yt-extract lib/Ytkit/Extract.pm $(MANDATORY_PACKAGE)
	$(fatpack)

yt-rename-database: bin/yt-rename-database lib/Ytkit/RenameDatabase.pm $(MANDATORY_PACKAGE)
	$(fatpack)

yt-config: bin/yt-config lib/Ytkit/Config/CLI.pm $(MANDATORY_PACKAGE)
	$(fatpack)

yt-repl-topology: bin/yt-repl-topology lib/Ytkit/ReplTopology.pm $(MANDATORY_PACKAGE)
	$(fatpack)

yt-bulk-delete: bin/yt-bulk-delete lib/Ytkit/BulkDelete.pm $(MANDATORY_PACKAGE)
	$(fatpack)

yt-heartbeat: bin/yt-heartbeat lib/Ytkit/HeartBeat.pm $(MANDATORY_PACKAGE)
	$(fatpack)

yt-mdl-checker: bin/yt-mdl-checker lib/Ytkit/MDLChecker.pm $(MANDATORY_PACKAGE)
	$(fatpack)

yt-sandbox: bin/yt-sandbox lib/Ytkit/Sandbox.pm lib/Ytkit/Sandbox/Node.pm $(MANDATORY_PACKAGE)
	$(fatpack)

yt-admin: bin/yt-admin lib/Ytkit/AdminTool.pm lib/Ytkit/AdminTool/DDL.pm $(MANDATORY_PACKAGE)
	$(fatpack)

