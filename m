From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] expliot: update overrides
Date: Fri, 12 Sep 2025 04:34:04 +0000
Message-ID: <442199.c3283622082@nixpkgs.nixlore.dev>
In-Reply-To: <442199@nixpkgs.nixlore.dev>
References: <442199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442199#issuecomment-3283622082
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 442199`
Commit: `488a385a157b75031a2214b0410dbe595ecd2c52`

---
### `x86_64-linux`

  :x: 18 packages failed to build:

- bashate
- bashate.dist
- ceph (ceph-dev)
- ceph-client
- ceph-csi
- ceph.dev (ceph-dev.dev)
- ceph.doc (ceph-dev.doc)
- libceph (ceph.lib, libceph.dev, libceph.doc, libceph.lib, libceph.man)
- ceph.man (ceph-dev.man)
- kolla
- kolla.dist
- qemu_full
- qemu_full.debug
- qemu_full.doc
- qemu_full.ga
- sambaFull (samba4Full)
- sambaFull.dev (samba4Full.dev)
- sambaFull.man (samba4Full.man)

  :white_check_mark: 201 packages built:

- baboossh
- baboossh.dist
- barbicanclient (python313Packages.python-barbicanclient)
- barbicanclient.dist (python313Packages.python-barbicanclient.dist)
- expliot
- expliot.dist
- faraday-cli
- faraday-cli.dist
- glanceclient (python313Packages.python-glanceclient)
- glanceclient.dist (python313Packages.python-glanceclient.dist)
- heatclient (python313Packages.python-heatclient)
- heatclient.dist (python313Packages.python-heatclient.dist)
- html5validator
- html5validator.dist
- ironicclient (python313Packages.python-ironicclient)
- ironicclient.dist (python313Packages.python-ironicclient.dist)
- jenkins-job-builder (python313Packages.jenkins-job-builder)
- jenkins-job-builder.dist (python313Packages.jenkins-job-builder.dist)
- magnumclient (python313Packages.python-magnumclient)
- magnumclient.dist (python313Packages.python-magnumclient.dist)
- manilaclient (python313Packages.python-manilaclient)
- manilaclient.dist (python313Packages.python-manilaclient.dist)
- mistralclient (python313Packages.python-mistralclient)
- mistralclient.dist (python313Packages.python-mistralclient.dist)
- neutronclient (python313Packages.python-neutronclient)
- neutronclient.dist (python313Packages.python-neutronclient.dist)
- nmap-parse
- openstackclient (python313Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python313Packages.python-openstackclient.dist)
- python312Packages.angrcli
- python312Packages.angrcli.dist
- python312Packages.cliff
- python312Packages.cliff.dist
- python312Packages.cmd2
- python312Packages.cmd2-ext-test
- python312Packages.cmd2-ext-test.dist
- python312Packages.cmd2.dist
- python312Packages.hacking
- python312Packages.hacking.dist
- python312Packages.jenkins-job-builder
- python312Packages.jenkins-job-builder.dist
- python312Packages.keystoneauth1
- python312Packages.keystoneauth1.dist
- python312Packages.openstacksdk
- python312Packages.openstacksdk.dist
- python312Packages.openstacksdk.man
- python312Packages.os-client-config
- python312Packages.os-client-config.dist
- python312Packages.osc-lib
- python312Packages.osc-lib.dist
- python312Packages.osc-placement
- python312Packages.osc-placement.dist
- python312Packages.oslo-concurrency
- python312Packages.oslo-concurrency.dist
- python312Packages.oslo-config
- python312Packages.oslo-config.dist
- python312Packages.oslo-context
- python312Packages.oslo-context.dist
- python312Packages.oslo-db
- python312Packages.oslo-db.dist
- python312Packages.oslo-i18n
- python312Packages.oslo-i18n.dist
- python312Packages.oslo-log
- python312Packages.oslo-log.dist
- python312Packages.oslo-metrics
- python312Packages.oslo-metrics.dist
- python312Packages.oslo-serialization
- python312Packages.oslo-serialization.dist
- python312Packages.oslo-utils
- python312Packages.oslo-utils.dist
- python312Packages.osprofiler
- python312Packages.osprofiler.dist
- python312Packages.pyghmi
- python312Packages.pyghmi.dist
- python312Packages.pysim
- python312Packages.pysim.dist
- python312Packages.python-aodhclient
- python312Packages.python-aodhclient.dist
- python312Packages.python-barbicanclient
- python312Packages.python-barbicanclient.dist
- python312Packages.python-cinderclient
- python312Packages.python-cinderclient.dist
- python312Packages.python-designateclient
- python312Packages.python-designateclient.dist
- python312Packages.python-glanceclient
- python312Packages.python-glanceclient.dist
- python312Packages.python-heatclient
- python312Packages.python-heatclient.dist
- python312Packages.python-ironicclient
- python312Packages.python-ironicclient.dist
- python312Packages.python-jenkins
- python312Packages.python-jenkins.dist
- python312Packages.python-keystoneclient
- python312Packages.python-keystoneclient.dist
- python312Packages.python-magnumclient
- python312Packages.python-magnumclient.dist
- python312Packages.python-manilaclient
- python312Packages.python-manilaclient.dist
- python312Packages.python-mistralclient
- python312Packages.python-mistralclient.dist
- python312Packages.python-neutronclient
- python312Packages.python-neutronclient.dist
- python312Packages.python-novaclient
- python312Packages.python-novaclient.dist
- python312Packages.python-octaviaclient
- python312Packages.python-octaviaclient.dist
- python312Packages.python-openstackclient
- python312Packages.python-openstackclient.dist
- python312Packages.python-swiftclient
- python312Packages.python-swiftclient.dist
- python312Packages.python-troveclient
- python312Packages.python-troveclient.dist
- python312Packages.python-watcherclient
- python312Packages.python-watcherclient.dist
- python312Packages.python-zaqarclient
- python312Packages.python-zaqarclient.dist
- python312Packages.python-zunclient
- python312Packages.python-zunclient.dist
- python312Packages.stestr
- python312Packages.stestr.dist
- python312Packages.tempest
- python312Packages.tempest.dist
- python313Packages.angrcli
- python313Packages.angrcli.dist
- python313Packages.cliff
- python313Packages.cliff.dist
- python313Packages.cmd2
- python313Packages.cmd2-ext-test
- python313Packages.cmd2-ext-test.dist
- python313Packages.cmd2.dist
- python313Packages.hacking
- python313Packages.hacking.dist
- python313Packages.keystoneauth1
- python313Packages.keystoneauth1.dist
- python313Packages.openstacksdk
- python313Packages.openstacksdk.dist
- python313Packages.openstacksdk.man
- python313Packages.os-client-config
- python313Packages.os-client-config.dist
- python313Packages.osc-lib
- python313Packages.osc-lib.dist
- python313Packages.osc-placement
- python313Packages.osc-placement.dist
- python313Packages.oslo-concurrency
- python313Packages.oslo-concurrency.dist
- python313Packages.oslo-config
- python313Packages.oslo-config.dist
- python313Packages.oslo-context
- python313Packages.oslo-context.dist
- python313Packages.oslo-db
- python313Packages.oslo-db.dist
- python313Packages.oslo-i18n
- python313Packages.oslo-i18n.dist
- python313Packages.oslo-log
- python313Packages.oslo-log.dist
- python313Packages.oslo-metrics
- python313Packages.oslo-metrics.dist
- python313Packages.oslo-serialization
- python313Packages.oslo-serialization.dist
- python313Packages.oslo-utils
- python313Packages.oslo-utils.dist
- python313Packages.osprofiler
- python313Packages.osprofiler.dist
- python313Packages.pyghmi
- python313Packages.pyghmi.dist
- python313Packages.pysim
- python313Packages.pysim.dist
- python313Packages.python-aodhclient
- python313Packages.python-aodhclient.dist
- python313Packages.python-cinderclient
- python313Packages.python-cinderclient.dist
- python313Packages.python-designateclient
- python313Packages.python-designateclient.dist
- python313Packages.python-jenkins
- python313Packages.python-jenkins.dist
- python313Packages.python-keystoneclient
- python313Packages.python-keystoneclient.dist
- python313Packages.python-novaclient
- python313Packages.python-novaclient.dist
- python313Packages.python-octaviaclient
- python313Packages.python-octaviaclient.dist
- swiftclient (python313Packages.python-swiftclient)
- swiftclient.dist (python313Packages.python-swiftclient.dist)
- troveclient (python313Packages.python-troveclient)
- troveclient.dist (python313Packages.python-troveclient.dist)
- watcherclient (python313Packages.python-watcherclient)
- watcherclient.dist (python313Packages.python-watcherclient.dist)
- python313Packages.python-zaqarclient
- python313Packages.python-zaqarclient.dist
- zunclient (python313Packages.python-zunclient)
- zunclient.dist (python313Packages.python-zunclient.dist)
- python313Packages.stestr
- python313Packages.stestr.dist
- python313Packages.tempest
- python313Packages.tempest.dist
- reno
- reno.dist
- sccmhunter
- sccmhunter.dist
