From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subunit: 1.4.5 -> 1.4.6
Date: Tue, 19 May 2026 14:13:09 +0000
Message-ID: <521913.c4488632649@nixpkgs.nixlore.dev>
In-Reply-To: <521913@nixpkgs.nixlore.dev>
References: <521913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521913#issuecomment-4488632649
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`meshtasticd` fails to build even on master: #521952

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 521913`
Commit: `9f677545c91d129167101cd48c0f28b5954c1671`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- meshtasticd

  :white_check_mark: 202 packages built:

- barbicanclient (python313Packages.python-barbicanclient)
- barbicanclient.dist (python313Packages.python-barbicanclient.dist)
- bashate
- bashate.dist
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
- kolla
- kolla.dist
- magnumclient (python313Packages.python-magnumclient)
- magnumclient.dist (python313Packages.python-magnumclient.dist)
- manilaclient (python313Packages.python-manilaclient)
- manilaclient.dist (python313Packages.python-manilaclient.dist)
- mistralclient (python313Packages.python-mistralclient)
- mistralclient.dist (python313Packages.python-mistralclient.dist)
- neutronclient (python313Packages.python-neutronclient)
- neutronclient.dist (python313Packages.python-neutronclient.dist)
- openstackclient (python313Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python313Packages.python-openstackclient.dist)
- orcania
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
- python313Packages.oslotest
- python313Packages.oslotest.dist
- python313Packages.osprofiler
- python313Packages.osprofiler.dist
- python313Packages.pyghmi
- python313Packages.pyghmi.dist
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
- python313Packages.python-otcextensions
- python313Packages.python-otcextensions.dist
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
- python313Packages.reno
- python313Packages.reno.dist
- python313Packages.stestr
- python313Packages.stestr.dist
- python313Packages.stestrCheckHook
- python313Packages.subunit
- python313Packages.subunit.dist
- python313Packages.tempest
- python313Packages.tempest.dist
- python313Packages.testrepository
- python313Packages.testrepository.dist
- python314Packages.hacking
- python314Packages.hacking.dist
- python314Packages.jenkins-job-builder
- python314Packages.jenkins-job-builder.dist
- python314Packages.keystoneauth1
- python314Packages.keystoneauth1.dist
- python314Packages.openstacksdk
- python314Packages.openstacksdk.dist
- python314Packages.openstacksdk.man
- python314Packages.os-client-config
- python314Packages.os-client-config.dist
- python314Packages.osc-lib
- python314Packages.osc-lib.dist
- python314Packages.osc-placement
- python314Packages.osc-placement.dist
- python314Packages.oslo-concurrency
- python314Packages.oslo-concurrency.dist
- python314Packages.oslo-config
- python314Packages.oslo-config.dist
- python314Packages.oslo-context
- python314Packages.oslo-context.dist
- python314Packages.oslo-db
- python314Packages.oslo-db.dist
- python314Packages.oslo-i18n
- python314Packages.oslo-i18n.dist
- python314Packages.oslo-log
- python314Packages.oslo-log.dist
- python314Packages.oslo-metrics
- python314Packages.oslo-metrics.dist
- python314Packages.oslo-serialization
- python314Packages.oslo-serialization.dist
- python314Packages.oslo-utils
- python314Packages.oslo-utils.dist
- python314Packages.oslotest
- python314Packages.oslotest.dist
- python314Packages.osprofiler
- python314Packages.osprofiler.dist
- python314Packages.pyghmi
- python314Packages.pyghmi.dist
- python314Packages.python-aodhclient
- python314Packages.python-aodhclient.dist
- python314Packages.python-barbicanclient
- python314Packages.python-barbicanclient.dist
- python314Packages.python-cinderclient
- python314Packages.python-cinderclient.dist
- python314Packages.python-designateclient
- python314Packages.python-designateclient.dist
- python314Packages.python-glanceclient
- python314Packages.python-glanceclient.dist
- python314Packages.python-heatclient
- python314Packages.python-heatclient.dist
- python314Packages.python-ironicclient
- python314Packages.python-ironicclient.dist
- python314Packages.python-jenkins
- python314Packages.python-jenkins.dist
- python314Packages.python-keystoneclient
- python314Packages.python-keystoneclient.dist
- python314Packages.python-magnumclient
- python314Packages.python-magnumclient.dist
- python314Packages.python-manilaclient
- python314Packages.python-manilaclient.dist
- python314Packages.python-mistralclient
- python314Packages.python-mistralclient.dist
- python314Packages.python-neutronclient
- python314Packages.python-neutronclient.dist
- python314Packages.python-novaclient
- python314Packages.python-novaclient.dist
- python314Packages.python-octaviaclient
- python314Packages.python-octaviaclient.dist
- python314Packages.python-openstackclient
- python314Packages.python-openstackclient.dist
- python314Packages.python-otcextensions
- python314Packages.python-otcextensions.dist
- python314Packages.python-swiftclient
- python314Packages.python-swiftclient.dist
- python314Packages.python-troveclient
- python314Packages.python-troveclient.dist
- python314Packages.python-watcherclient
- python314Packages.python-watcherclient.dist
- python314Packages.python-zaqarclient
- python314Packages.python-zaqarclient.dist
- python314Packages.python-zunclient
- python314Packages.python-zunclient.dist
- python314Packages.reno
- python314Packages.reno.dist
- python314Packages.stestr
- python314Packages.stestr.dist
- python314Packages.stestrCheckHook
- python314Packages.subunit
- python314Packages.subunit.dist
- python314Packages.tempest
- python314Packages.tempest.dist
- python314Packages.testrepository
- python314Packages.testrepository.dist
- reno
- reno.dist
- subunit
- ulfius
- yder

---

Error logs: `x86_64-linux`

meshtasticd
<pre>    r = adapter.send(request, **kwargs)
  File &quot;/nix/store/fc8jd38a9lyk1pn464lpl8kp258rxwsl-python3.13-requests-2.33.1/lib/python3.13/site-packages/requests/adapters.py&quot;, line 678, in send
    raise ConnectionError(e, request=request)
requests.exceptions.ConnectionError: HTTPSConnectionPool(host=&#x27;github.com&#x27;, port=443): Max retries exceeded with url: /meshtastic/ArduinoThread/archive/b841b0415721f1341ea41cccfb4adccfaf951567.zip (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;github.com&#x27;, port=443): Failed to resolve &#x27;github.com&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))

============================================================

An unexpected error occurred. Further steps:

* Verify that you have the latest version of PlatformIO using
  `python -m pip install -U platformio` command

* Try to find answer in FAQ Troubleshooting section
  https://docs.platformio.org/page/faq/index.html

* Report this problem to the developers
  https://github.com/platformio/platformio-core/issues

============================================================
</pre>
