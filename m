From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update OpenStack packages
Date: Sun, 25 Jan 2026 18:43:09 +0000
Message-ID: <483651.c3797074354@nixpkgs.nixlore.dev>
In-Reply-To: <483651@nixpkgs.nixlore.dev>
References: <483651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483651#issuecomment-3797074354
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openstackclient build is still failing with Python 3.14, I will take a look later.

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 483651`
Commit: [`8d5f3e71bcaac5380a42bdd8d717b23797d456d7`](https://github.com/NixOS/nixpkgs/commit/8d5f3e71bcaac5380a42bdd8d717b23797d456d7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8d5f3e71bcaac5380a42bdd8d717b23797d456d7..pull/483651/head))
Merge: [`07949ebf78f7f9840def149b82f818ffc5f2b7ba`](https://github.com/NixOS/nixpkgs/commit/07949ebf78f7f9840def149b82f818ffc5f2b7ba)

Logs: https://github.com/anthonyroussel/nixpkgs-review-gha/actions/runs/21334389440

---
### `x86_64-linux`

  :x: 19 packages failed to build:

- papis (python313Packages.papis)
- papis.dist (python313Packages.papis.dist)
- python314Packages.papis
- python314Packages.papis.dist
- python314Packages.python-heatclient
- python314Packages.python-heatclient.dist
- python314Packages.python-magnumclient
- python314Packages.python-magnumclient.dist
- python314Packages.python-neutronclient
- python314Packages.python-neutronclient.dist
- python314Packages.python-octaviaclient
- python314Packages.python-octaviaclient.dist
- python314Packages.python-openstackclient
- python314Packages.python-openstackclient.dist
- python314Packages.python-troveclient
- python314Packages.python-troveclient.dist
- python314Packages.virtualenvwrapper
- python314Packages.virtualenvwrapper.dist
- tests.home-assistant-component-tests.concord232

  :white_check_mark: 248 packages built:

- bandit (python313Packages.bandit)
- bandit.dist (python313Packages.bandit.dist)
- barbicanclient (python313Packages.python-barbicanclient)
- barbicanclient.dist (python313Packages.python-barbicanclient.dist)
- bashate
- bashate.dist
- fromager
- fromager.dist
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
- localstack
- localstack.dist
- magnumclient (python313Packages.python-magnumclient)
- magnumclient.dist (python313Packages.python-magnumclient.dist)
- manilaclient (python313Packages.python-manilaclient)
- manilaclient.dist (python313Packages.python-manilaclient.dist)
- mistralclient (python313Packages.python-mistralclient)
- mistralclient.dist (python313Packages.python-mistralclient.dist)
- mpvScripts.autosub
- neutronclient (python313Packages.python-neutronclient)
- neutronclient.dist (python313Packages.python-neutronclient.dist)
- nox
- nox.dist
- openstackclient (python313Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python313Packages.python-openstackclient.dist)
- python313Packages.bugwarrior
- python313Packages.bugwarrior.dist
- python313Packages.cliff
- python313Packages.cliff.dist
- python313Packages.concord232
- python313Packages.concord232.dist
- python313Packages.doc8
- python313Packages.doc8.dist
- python313Packages.dogpile-cache
- python313Packages.dogpile-cache.dist
- python313Packages.e3-core
- python313Packages.e3-core.dist
- python313Packages.e3-testsuite
- python313Packages.e3-testsuite.dist
- python313Packages.hacking
- python313Packages.hacking.dist
- python313Packages.keystoneauth1
- python313Packages.keystoneauth1.dist
- python313Packages.localstack-ext
- python313Packages.localstack-ext.dist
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
- python313Packages.plux
- python313Packages.plux.dist
- python313Packages.pyeclib
- python313Packages.pyeclib.dist
- python313Packages.pyghmi
- python313Packages.pyghmi.dist
- python313Packages.pynx584
- python313Packages.pynx584.dist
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
- python313Packages.qiskit
- python313Packages.qiskit-aer
- python313Packages.qiskit-aer.dist
- python313Packages.qiskit.dist
- python313Packages.stestr
- python313Packages.stestr.dist
- python313Packages.stevedore
- python313Packages.stevedore.dist
- python313Packages.subliminal
- python313Packages.subliminal.dist
- python313Packages.swift
- python313Packages.swift.dist
- python313Packages.tempest
- python313Packages.tempest.dist
- python313Packages.tern
- python313Packages.tern.dist
- python313Packages.virtualenvwrapper
- python313Packages.virtualenvwrapper.dist
- python314Packages.bandit
- python314Packages.bandit.dist
- python314Packages.bugwarrior
- python314Packages.bugwarrior.dist
- python314Packages.cliff
- python314Packages.cliff.dist
- python314Packages.concord232
- python314Packages.concord232.dist
- python314Packages.doc8
- python314Packages.doc8.dist
- python314Packages.dogpile-cache
- python314Packages.dogpile-cache.dist
- python314Packages.e3-core
- python314Packages.e3-core.dist
- python314Packages.e3-testsuite
- python314Packages.e3-testsuite.dist
- python314Packages.hacking
- python314Packages.hacking.dist
- python314Packages.jenkins-job-builder
- python314Packages.jenkins-job-builder.dist
- python314Packages.keystoneauth1
- python314Packages.keystoneauth1.dist
- python314Packages.localstack-ext
- python314Packages.localstack-ext.dist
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
- python314Packages.osprofiler
- python314Packages.osprofiler.dist
- python314Packages.plux
- python314Packages.plux.dist
- python314Packages.pyeclib
- python314Packages.pyeclib.dist
- python314Packages.pyghmi
- python314Packages.pyghmi.dist
- python314Packages.pynx584
- python314Packages.pynx584.dist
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
- python314Packages.python-ironicclient
- python314Packages.python-ironicclient.dist
- python314Packages.python-jenkins
- python314Packages.python-jenkins.dist
- python314Packages.python-keystoneclient
- python314Packages.python-keystoneclient.dist
- python314Packages.python-manilaclient
- python314Packages.python-manilaclient.dist
- python314Packages.python-mistralclient
- python314Packages.python-mistralclient.dist
- python314Packages.python-novaclient
- python314Packages.python-novaclient.dist
- python314Packages.python-swiftclient
- python314Packages.python-swiftclient.dist
- python314Packages.python-watcherclient
- python314Packages.python-watcherclient.dist
- python314Packages.python-zaqarclient
- python314Packages.python-zaqarclient.dist
- python314Packages.python-zunclient
- python314Packages.python-zunclient.dist
- python314Packages.qiskit
- python314Packages.qiskit-aer
- python314Packages.qiskit-aer.dist
- python314Packages.qiskit.dist
- python314Packages.stestr
- python314Packages.stestr.dist
- python314Packages.stevedore
- python314Packages.stevedore.dist
- python314Packages.subliminal
- python314Packages.subliminal.dist
- python314Packages.swift
- python314Packages.swift.dist
- python314Packages.tempest
- python314Packages.tempest.dist
- python314Packages.tern
- python314Packages.tern.dist
- reno
- reno.dist
- rucio
- rucio.dist
- tests.home-assistant-component-tests.nx584

---

Error logs: `x86_64-linux`

papis
<pre>tests/commands/test_edit.py::test_edit_run
  /nix/store/x3lycr35nb419cfrizd6ddds2k6h2l3z-python3.13-stevedore-5.6.0/lib/python3.13/site-packages/stevedore/extension.py:187: DeprecationWarning: The verify_requirements argument is now a no-op and is deprecated for removal. Remove the argument from calls.
    warnings.warn(

../../nix/store/7n1h5a6pabzkwb81wbwygicv0lk126ql-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/assertion/rewrite.py:186
  /nix/store/7n1h5a6pabzkwb81wbwygicv0lk126ql-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/assertion/rewrite.py:186: UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html. The pkg_resources package is slated for removal as early as 2025-11-30. Refrain from using this package or pin to Setuptools&lt;81.
    exec(co, module.__dict__)

tests/commands/test_git.py::test_git_cli
  /nix/store/bzj72mzd7wb18f03qfk54i1n01gz966z-python3.13-click-8.3.1/lib/python3.13/site-packages/click/core.py:1223: UserWarning: The parameter --prefix is used more than once. Remove its duplicate as parameters should be unique.
    parser = self.make_parser(ctx)

tests/commands/test_git.py::test_git_cli
  /nix/store/bzj72mzd7wb18f03qfk54i1n01gz966z-python3.13-click-8.3.1/lib/python3.13/site-packages/click/core.py:1216: UserWarning: The parameter --prefix is used more than once. Remove its duplicate as parameters should be unique.
    self.parse_args(ctx, args)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/commands/test_git.py::test_git_cli - FileNotFoundError: Command not found: &#x27;init&#x27;
= 1 failed, 225 passed, 5 skipped, 1 deselected, 9 xfailed, 12 warnings in 24.09s =</pre>

python314Packages.python-openstackclient
<pre>

======
Totals
======
Ran: 2744 tests in 21.4243 sec.
 - Passed: 2742
 - Skipped: 0
 - Expected Fail: 0
 - Unexpected Success: 0
 - Failed: 2
Sum of execute time for each test: 74.5839 sec.

==============
Worker Balance
==============
 - Worker 0 (626 tests) =&gt; 0:00:19.391199
 - Worker 1 (768 tests) =&gt; 0:00:20.522201
 - Worker 2 (665 tests) =&gt; 0:00:20.625096
 - Worker 3 (685 tests) =&gt; 0:00:16.847826</pre>

tests.home-assistant-component-tests.concord232
<pre>INFO:homeassistant.loader:Loaded binary_sensor from homeassistant.components.binary_sensor
INFO:homeassistant.loader:Loaded concord232 from homeassistant.components.concord232
INFO:homeassistant.setup:Setting up binary_sensor
INFO:homeassistant.components.binary_sensor:Setting up concord232.binary_sensor
WARNING:asyncio:Executing &lt;Task pending name=&#x27;Task-301&#x27; coro=&lt;test_zone_update_refresh() running at /build/source/tests/components/concord232/test_binary_sensor.py:158&gt; cb=[_run_until_complete_cb() at /nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/asyncio/base_events.py:181] created at /nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/asyncio/runners.py:100&gt; took 10.000 seconds
WARNING:homeassistant.components.binary_sensor:Updating concord232 binary_sensor took longer than the scheduled update interval 0:00:10
WARNING:homeassistant.helpers.entity:Update of binary_sensor.zone_1 is taking over 10 seconds
WARNING:asyncio:Executing &lt;Task pending name=&#x27;Task-301&#x27; coro=&lt;test_zone_update_refresh() running at /build/source/tests/components/concord232/test_binary_sensor.py:162&gt; cb=[_run_until_complete_cb() at /nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/asyncio/base_events.py:181] created at /nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/asyncio/runners.py:100&gt; took 10.000 seconds
------------------------------ Captured log call -------------------------------
2023-10-21 00:00:00.000 INFO     SyncWorker_0 homeassistant.loader:loader.py:784 Loaded binary_sensor from homeassistant.components.binary_sensor
2023-10-21 00:00:00.000 INFO     SyncWorker_0 homeassistant.loader:loader.py:784 Loaded concord232 from homeassistant.components.concord232
2023-10-21 00:00:00.000 INFO     MainThread homeassistant.setup:setup.py:393 Setting up binary_sensor
2023-10-21 00:00:00.000 INFO     MainThread homeassistant.components.binary_sensor:entity_platform.py:444 Setting up concord232.binary_sensor
2023-10-21 00:00:10.000 WARNING  MainThread asyncio:base_events.py:2045 Executing &lt;Task pending name=&#x27;Task-301&#x27; coro=&lt;test_zone_update_refresh() running at /build/source/tests/components/concord232/test_binary_sensor.py:158&gt; cb=[_run_until_complete_cb() at /nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/asyncio/base_events.py:181] created at /nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/asyncio/runners.py:100&gt; took 10.000 seconds
2023-10-21 00:00:20.000 WARNING  MainThread homeassistant.components.binary_sensor:entity_platform.py:1126 Updating concord232 binary_sensor took longer than the scheduled update interval 0:00:10
2023-10-21 00:00:20.000 WARNING  MainThread homeassistant.helpers.entity:entity.py:1282 Update of binary_sensor.zone_1 is taking over 10 seconds
2023-10-21 00:00:20.000 WARNING  MainThread asyncio:base_events.py:2045 Executing &lt;Task pending name=&#x27;Task-301&#x27; coro=&lt;test_zone_update_refresh() running at /build/source/tests/components/concord232/test_binary_sensor.py:162&gt; cb=[_run_until_complete_cb() at /nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/asyncio/base_events.py:181] created at /nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/asyncio/runners.py:100&gt; took 10.000 seconds
=========================== short test summary info ============================
FAILED tests/components/concord232/test_binary_sensor.py::test_zone_update_refresh - AssertionError: assert &#x27;off&#x27; == &#x27;on&#x27;
========================= 1 failed, 21 passed in 2.13s =========================</pre>

---
### `aarch64-linux`

  :x: 18 packages failed to build:

- papis (python313Packages.papis)
- papis.dist (python313Packages.papis.dist)
- python314Packages.papis
- python314Packages.papis.dist
- python314Packages.python-heatclient
- python314Packages.python-heatclient.dist
- python314Packages.python-magnumclient
- python314Packages.python-magnumclient.dist
- python314Packages.python-neutronclient
- python314Packages.python-neutronclient.dist
- python314Packages.python-octaviaclient
- python314Packages.python-octaviaclient.dist
- python314Packages.python-openstackclient
- python314Packages.python-openstackclient.dist
- python314Packages.python-troveclient
- python314Packages.python-troveclient.dist
- python314Packages.virtualenvwrapper
- python314Packages.virtualenvwrapper.dist

  :white_check_mark: 249 packages built:

- bandit (python313Packages.bandit)
- bandit.dist (python313Packages.bandit.dist)
- barbicanclient (python313Packages.python-barbicanclient)
- barbicanclient.dist (python313Packages.python-barbicanclient.dist)
- bashate
- bashate.dist
- fromager
- fromager.dist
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
- localstack
- localstack.dist
- magnumclient (python313Packages.python-magnumclient)
- magnumclient.dist (python313Packages.python-magnumclient.dist)
- manilaclient (python313Packages.python-manilaclient)
- manilaclient.dist (python313Packages.python-manilaclient.dist)
- mistralclient (python313Packages.python-mistralclient)
- mistralclient.dist (python313Packages.python-mistralclient.dist)
- mpvScripts.autosub
- neutronclient (python313Packages.python-neutronclient)
- neutronclient.dist (python313Packages.python-neutronclient.dist)
- nox
- nox.dist
- openstackclient (python313Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python313Packages.python-openstackclient.dist)
- python313Packages.bugwarrior
- python313Packages.bugwarrior.dist
- python313Packages.cliff
- python313Packages.cliff.dist
- python313Packages.concord232
- python313Packages.concord232.dist
- python313Packages.doc8
- python313Packages.doc8.dist
- python313Packages.dogpile-cache
- python313Packages.dogpile-cache.dist
- python313Packages.e3-core
- python313Packages.e3-core.dist
- python313Packages.e3-testsuite
- python313Packages.e3-testsuite.dist
- python313Packages.hacking
- python313Packages.hacking.dist
- python313Packages.keystoneauth1
- python313Packages.keystoneauth1.dist
- python313Packages.localstack-ext
- python313Packages.localstack-ext.dist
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
- python313Packages.plux
- python313Packages.plux.dist
- python313Packages.pyeclib
- python313Packages.pyeclib.dist
- python313Packages.pyghmi
- python313Packages.pyghmi.dist
- python313Packages.pynx584
- python313Packages.pynx584.dist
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
- python313Packages.qiskit
- python313Packages.qiskit-aer
- python313Packages.qiskit-aer.dist
- python313Packages.qiskit.dist
- python313Packages.stestr
- python313Packages.stestr.dist
- python313Packages.stevedore
- python313Packages.stevedore.dist
- python313Packages.subliminal
- python313Packages.subliminal.dist
- python313Packages.swift
- python313Packages.swift.dist
- python313Packages.tempest
- python313Packages.tempest.dist
- python313Packages.tern
- python313Packages.tern.dist
- python313Packages.virtualenvwrapper
- python313Packages.virtualenvwrapper.dist
- python314Packages.bandit
- python314Packages.bandit.dist
- python314Packages.bugwarrior
- python314Packages.bugwarrior.dist
- python314Packages.cliff
- python314Packages.cliff.dist
- python314Packages.concord232
- python314Packages.concord232.dist
- python314Packages.doc8
- python314Packages.doc8.dist
- python314Packages.dogpile-cache
- python314Packages.dogpile-cache.dist
- python314Packages.e3-core
- python314Packages.e3-core.dist
- python314Packages.e3-testsuite
- python314Packages.e3-testsuite.dist
- python314Packages.hacking
- python314Packages.hacking.dist
- python314Packages.jenkins-job-builder
- python314Packages.jenkins-job-builder.dist
- python314Packages.keystoneauth1
- python314Packages.keystoneauth1.dist
- python314Packages.localstack-ext
- python314Packages.localstack-ext.dist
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
- python314Packages.osprofiler
- python314Packages.osprofiler.dist
- python314Packages.plux
- python314Packages.plux.dist
- python314Packages.pyeclib
- python314Packages.pyeclib.dist
- python314Packages.pyghmi
- python314Packages.pyghmi.dist
- python314Packages.pynx584
- python314Packages.pynx584.dist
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
- python314Packages.python-ironicclient
- python314Packages.python-ironicclient.dist
- python314Packages.python-jenkins
- python314Packages.python-jenkins.dist
- python314Packages.python-keystoneclient
- python314Packages.python-keystoneclient.dist
- python314Packages.python-manilaclient
- python314Packages.python-manilaclient.dist
- python314Packages.python-mistralclient
- python314Packages.python-mistralclient.dist
- python314Packages.python-novaclient
- python314Packages.python-novaclient.dist
- python314Packages.python-swiftclient
- python314Packages.python-swiftclient.dist
- python314Packages.python-watcherclient
- python314Packages.python-watcherclient.dist
- python314Packages.python-zaqarclient
- python314Packages.python-zaqarclient.dist
- python314Packages.python-zunclient
- python314Packages.python-zunclient.dist
- python314Packages.qiskit
- python314Packages.qiskit-aer
- python314Packages.qiskit-aer.dist
- python314Packages.qiskit.dist
- python314Packages.stestr
- python314Packages.stestr.dist
- python314Packages.stevedore
- python314Packages.stevedore.dist
- python314Packages.subliminal
- python314Packages.subliminal.dist
- python314Packages.swift
- python314Packages.swift.dist
- python314Packages.tempest
- python314Packages.tempest.dist
- python314Packages.tern
- python314Packages.tern.dist
- reno
- reno.dist
- rucio
- rucio.dist
- tests.home-assistant-component-tests.concord232
- tests.home-assistant-component-tests.nx584

---

Error logs: `aarch64-linux`

papis
<pre>tests/commands/test_edit.py::test_edit_run
  /nix/store/3bcqm3xa9znn8z2qwrqrvixby6w61hp1-python3.13-stevedore-5.6.0/lib/python3.13/site-packages/stevedore/extension.py:187: DeprecationWarning: The verify_requirements argument is now a no-op and is deprecated for removal. Remove the argument from calls.
    warnings.warn(

../../nix/store/xlx943p9l775fqpzbrh2k8acyjw8s8gs-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/assertion/rewrite.py:186
  /nix/store/xlx943p9l775fqpzbrh2k8acyjw8s8gs-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/assertion/rewrite.py:186: UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html. The pkg_resources package is slated for removal as early as 2025-11-30. Refrain from using this package or pin to Setuptools&lt;81.
    exec(co, module.__dict__)

tests/commands/test_git.py::test_git_cli
  /nix/store/0yqmcgb598mav1764aqaabg21379siy4-python3.13-click-8.3.1/lib/python3.13/site-packages/click/core.py:1223: UserWarning: The parameter --prefix is used more than once. Remove its duplicate as parameters should be unique.
    parser = self.make_parser(ctx)

tests/commands/test_git.py::test_git_cli
  /nix/store/0yqmcgb598mav1764aqaabg21379siy4-python3.13-click-8.3.1/lib/python3.13/site-packages/click/core.py:1216: UserWarning: The parameter --prefix is used more than once. Remove its duplicate as parameters should be unique.
    self.parse_args(ctx, args)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/commands/test_git.py::test_git_cli - FileNotFoundError: Command not found: &#x27;init&#x27;
= 1 failed, 225 passed, 5 skipped, 1 deselected, 9 xfailed, 12 warnings in 14.40s =</pre>

python314Packages.python-openstackclient
<pre>

======
Totals
======
Ran: 2744 tests in 12.6073 sec.
 - Passed: 2742
 - Skipped: 0
 - Expected Fail: 0
 - Unexpected Success: 0
 - Failed: 2
Sum of execute time for each test: 42.3290 sec.

==============
Worker Balance
==============
 - Worker 0 (626 tests) =&gt; 0:00:11.612912
 - Worker 1 (768 tests) =&gt; 0:00:12.302496
 - Worker 2 (665 tests) =&gt; 0:00:11.607596
 - Worker 3 (685 tests) =&gt; 0:00:10.178553</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 28 packages failed to build:

- fromager
- fromager.dist
- papis (python313Packages.papis)
- papis.dist (python313Packages.papis.dist)
- python313Packages.pyeclib
- python313Packages.pyeclib.dist
- python313Packages.swift
- python313Packages.swift.dist
- python314Packages.papis
- python314Packages.papis.dist
- python314Packages.pyeclib
- python314Packages.pyeclib.dist
- python314Packages.python-heatclient
- python314Packages.python-heatclient.dist
- python314Packages.python-magnumclient
- python314Packages.python-magnumclient.dist
- python314Packages.python-neutronclient
- python314Packages.python-neutronclient.dist
- python314Packages.python-octaviaclient
- python314Packages.python-octaviaclient.dist
- python314Packages.python-openstackclient
- python314Packages.python-openstackclient.dist
- python314Packages.python-troveclient
- python314Packages.python-troveclient.dist
- python314Packages.swift
- python314Packages.swift.dist
- python314Packages.virtualenvwrapper
- python314Packages.virtualenvwrapper.dist

  :white_check_mark: 225 packages built:

- bandit (python313Packages.bandit)
- bandit.dist (python313Packages.bandit.dist)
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
- localstack
- localstack.dist
- magnumclient (python313Packages.python-magnumclient)
- magnumclient.dist (python313Packages.python-magnumclient.dist)
- manilaclient (python313Packages.python-manilaclient)
- manilaclient.dist (python313Packages.python-manilaclient.dist)
- mistralclient (python313Packages.python-mistralclient)
- mistralclient.dist (python313Packages.python-mistralclient.dist)
- mpvScripts.autosub
- neutronclient (python313Packages.python-neutronclient)
- neutronclient.dist (python313Packages.python-neutronclient.dist)
- nox
- nox.dist
- openstackclient (python313Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python313Packages.python-openstackclient.dist)
- python313Packages.bugwarrior
- python313Packages.bugwarrior.dist
- python313Packages.cliff
- python313Packages.cliff.dist
- python313Packages.concord232
- python313Packages.concord232.dist
- python313Packages.doc8
- python313Packages.doc8.dist
- python313Packages.dogpile-cache
- python313Packages.dogpile-cache.dist
- python313Packages.hacking
- python313Packages.hacking.dist
- python313Packages.keystoneauth1
- python313Packages.keystoneauth1.dist
- python313Packages.localstack-ext
- python313Packages.localstack-ext.dist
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
- python313Packages.plux
- python313Packages.plux.dist
- python313Packages.pyghmi
- python313Packages.pyghmi.dist
- python313Packages.pynx584
- python313Packages.pynx584.dist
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
- python313Packages.qiskit
- python313Packages.qiskit.dist
- python313Packages.stestr
- python313Packages.stestr.dist
- python313Packages.stevedore
- python313Packages.stevedore.dist
- python313Packages.subliminal
- python313Packages.subliminal.dist
- python313Packages.tempest
- python313Packages.tempest.dist
- python313Packages.tern
- python313Packages.tern.dist
- python313Packages.virtualenvwrapper
- python313Packages.virtualenvwrapper.dist
- python314Packages.bandit
- python314Packages.bandit.dist
- python314Packages.bugwarrior
- python314Packages.bugwarrior.dist
- python314Packages.cliff
- python314Packages.cliff.dist
- python314Packages.concord232
- python314Packages.concord232.dist
- python314Packages.doc8
- python314Packages.doc8.dist
- python314Packages.dogpile-cache
- python314Packages.dogpile-cache.dist
- python314Packages.hacking
- python314Packages.hacking.dist
- python314Packages.jenkins-job-builder
- python314Packages.jenkins-job-builder.dist
- python314Packages.keystoneauth1
- python314Packages.keystoneauth1.dist
- python314Packages.localstack-ext
- python314Packages.localstack-ext.dist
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
- python314Packages.osprofiler
- python314Packages.osprofiler.dist
- python314Packages.plux
- python314Packages.plux.dist
- python314Packages.pyghmi
- python314Packages.pyghmi.dist
- python314Packages.pynx584
- python314Packages.pynx584.dist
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
- python314Packages.python-ironicclient
- python314Packages.python-ironicclient.dist
- python314Packages.python-jenkins
- python314Packages.python-jenkins.dist
- python314Packages.python-keystoneclient
- python314Packages.python-keystoneclient.dist
- python314Packages.python-manilaclient
- python314Packages.python-manilaclient.dist
- python314Packages.python-mistralclient
- python314Packages.python-mistralclient.dist
- python314Packages.python-novaclient
- python314Packages.python-novaclient.dist
- python314Packages.python-swiftclient
- python314Packages.python-swiftclient.dist
- python314Packages.python-watcherclient
- python314Packages.python-watcherclient.dist
- python314Packages.python-zaqarclient
- python314Packages.python-zaqarclient.dist
- python314Packages.python-zunclient
- python314Packages.python-zunclient.dist
- python314Packages.qiskit
- python314Packages.qiskit.dist
- python314Packages.stestr
- python314Packages.stestr.dist
- python314Packages.stevedore
- python314Packages.stevedore.dist
- python314Packages.subliminal
- python314Packages.subliminal.dist
- python314Packages.tempest
- python314Packages.tempest.dist
- python314Packages.tern
- python314Packages.tern.dist
- reno
- reno.dist
- rucio
- rucio.dist

---

Error logs: `x86_64-darwin`

fromager
<pre>DEBUG    fromager.packagesettings:packagesettings.py:913 test-pkg: max_num_job_cores=1, cpu_cores_per_job=4, cpu_count=3
DEBUG    fromager.packagesettings:packagesettings.py:921 test-pkg: max_num_jobs_memory=1, memory_per_job_gb=4.0, free_memory=0.9 GiB
DEBUG    fromager.packagesettings:packagesettings.py:929 test-pkg: parallel builds parallel_builds=1 (free_memory=0.9 GiB, cpu_count=3, max_jobs=1)
DEBUG    fromager.build_environment:build_environment.py:174 creating build environment in /nix/build/nix-92515-2541243485/pytest-of-_nixbld3/pytest-0/test_pbi_test_pkg_extra_enviro0/build-3.13.11
DEBUG    fromager.external_commands:external_commands.py:73 running:  uv venv --verbose --python /nix/store/5wy2gaa1kaskq3j63zwl1jw6a0ffllx5-python3-3.13.11/bin/python3.13 --no-project /nix/build/nix-92515-2541243485/pytest-of-_nixbld3/pytest-0/test_pbi_test_pkg_extra_enviro0/build-3.13.11 in .
ERROR    fromager.external_commands:external_commands.py:102 [&#x27;uv&#x27;, &#x27;venv&#x27;, &#x27;--verbose&#x27;, &#x27;--python&#x27;, &#x27;/nix/store/5wy2gaa1kaskq3j63zwl1jw6a0ffllx5-python3-3.13.11/bin/python3.13&#x27;, &#x27;--no-project&#x27;, &#x27;/nix/build/nix-92515-2541243485/pytest-of-_nixbld3/pytest-0/test_pbi_test_pkg_extra_enviro0/build-3.13.11&#x27;] failed with DEBUG uv 0.9.26
DEBUG Acquired shared lock for `/nix/build/nix-92515-2541243485/.home/.cache/uv`
DEBUG Using Python request `/nix/store/5wy2gaa1kaskq3j63zwl1jw6a0ffllx5-python3-3.13.11/bin/python3.13` from explicit request
DEBUG Using request timeout of 30s

thread &#x27;main2&#x27; (430660) panicked at /nix/var/nix/builds/nix-95168-3100600078/uv-0.9.26-vendor/system-configuration-0.6.1/src/dynamic_store.rs:154:1:
Attempted to create a NULL object.
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
DEBUG Released lock at `/nix/build/nix-92515-2541243485/.home/.cache/uv/.lock`

thread &#x27;main&#x27; (429697) panicked at /nix/var/nix/builds/nix-95168-3100600078/source/crates/uv/src/lib.rs:2648:10:
Tokio executor failed, was there a panic?: Any { .. }
=========================== short test summary info ============================
FAILED tests/test_packagesettings.py::test_pbi_test_pkg_extra_environ - subprocess.CalledProcessError: Command &#x27;[&#x27;uv&#x27;, &#x27;venv&#x27;, &#x27;--verbose&#x27;, &#x27;--pyth...
=========== 1 failed, 288 passed, 1 skipped, 4 deselected in 30.88s ============</pre>

papis
<pre>tests/commands/test_edit.py::test_edit_run
  /nix/store/0vbhvflsxd3rxripc4hvp4y5sf6dqvsq-python3.13-stevedore-5.6.0/lib/python3.13/site-packages/stevedore/extension.py:187: DeprecationWarning: The verify_requirements argument is now a no-op and is deprecated for removal. Remove the argument from calls.
    warnings.warn(

../../../store/63j8z0bd3in70x9j533l2i7mmyi10ff9-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/assertion/rewrite.py:186
  /nix/store/63j8z0bd3in70x9j533l2i7mmyi10ff9-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/assertion/rewrite.py:186: UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html. The pkg_resources package is slated for removal as early as 2025-11-30. Refrain from using this package or pin to Setuptools&lt;81.
    exec(co, module.__dict__)

tests/commands/test_git.py::test_git_cli
  /nix/store/r2qk849jg6l31lbjp91lqfyjd09lhx35-python3.13-click-8.3.1/lib/python3.13/site-packages/click/core.py:1223: UserWarning: The parameter --prefix is used more than once. Remove its duplicate as parameters should be unique.
    parser = self.make_parser(ctx)

tests/commands/test_git.py::test_git_cli
  /nix/store/r2qk849jg6l31lbjp91lqfyjd09lhx35-python3.13-click-8.3.1/lib/python3.13/site-packages/click/core.py:1216: UserWarning: The parameter --prefix is used more than once. Remove its duplicate as parameters should be unique.
    self.parse_args(ctx, args)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/commands/test_git.py::test_git_cli - FileNotFoundError: Command not found: &#x27;init&#x27;
= 1 failed, 224 passed, 6 skipped, 1 deselected, 9 xfailed, 12 warnings in 64.38s (0:01:04) =</pre>

python313Packages.pyeclib
<pre>test/test_pyeclib_cli.py:210: AssertionError
=============================== warnings summary ===============================
test/test_pyeclib_api.py::TestPyECLibDriver::test_valid_ec_types
  /nix/build/nix-92515-2541243481/source/test/test_pyeclib_api.py:166: FutureWarning: Jerasure support is deprecated and may be removed in a future release
    ECDriver(k=_k, m=_m, ec_type=_type, validate=True)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_pyeclib_api.py::TestPyECLibDriver::test_attribute_error_in_the_error_handling - AssertionError: 0 not greater than 0
FAILED test/test_pyeclib_api.py::TestPyECLibDriver::test_import_error_in_the_error_handling - AssertionError: 0 not greater than 0
FAILED test/test_pyeclib_c.py::TestPyECLib::test_destroy - pyeclib.ec_iface.ECBackendInstanceNotAvailable: pyeclib_c_init ERROR: Backe...
FAILED test/test_pyeclib_c.py::TestPyECLib::test_destroy_one_leaves_other_usable - pyeclib.ec_iface.ECBackendInstanceNotAvailable: pyeclib_c_init ERROR: Backe...
FAILED test/test_pyeclib_cli.py::TestList::test_list - AssertionError: Items in the second set but not the first:
FAILED test/test_pyeclib_cli.py::TestList::test_list_available - AssertionError: False is not true
FAILED test/test_pyeclib_cli.py::TestList::test_list_available_abbreviation - AssertionError: False is not true
FAILED test/test_pyeclib_cli.py::TestList::test_list_multiple_mixed_status - AssertionError: Lists differ: [[&#x27;liberasurecode_rs_vand&#x27;, &#x27;missing&#x27;], [&#x27;mis...
FAILED test/test_pyeclib_cli.py::TestList::test_list_one - AssertionError: Lists differ: [[&#x27;liberasurecode_rs_vand&#x27;, &#x27;missing&#x27;]] != [[...
FAILED test/test_pyeclib_cli.py::TestCheck::test_check_available - AssertionError: &#x27;liberasurecode_rs_vand is available\n&#x27; != &#x27;liberasurecode_...
FAILED test/test_pyeclib_cli.py::TestCheck::test_check_quiet_available - AssertionError: 1 != 0
===== 11 failed, 30 passed, 14 skipped, 1 deselected, 1 warning in 15.77s ======</pre>

python314Packages.papis
<pre>tests/commands/test_edit.py::test_edit_run
  /nix/store/zbff1w3f1nsvchdws18zbq7k2illi26i-python3.14-stevedore-5.6.0/lib/python3.14/site-packages/stevedore/extension.py:187: DeprecationWarning: The verify_requirements argument is now a no-op and is deprecated for removal. Remove the argument from calls.
    warnings.warn(

../../../store/rkrlpipv4idy1ipgxr85d5mis42nyd04-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/assertion/rewrite.py:186
  /nix/store/rkrlpipv4idy1ipgxr85d5mis42nyd04-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/assertion/rewrite.py:186: UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html. The pkg_resources package is slated for removal as early as 2025-11-30. Refrain from using this package or pin to Setuptools&lt;81.
    exec(co, module.__dict__)

tests/commands/test_git.py::test_git_cli
  /nix/store/b9m0dhxajgyaf3cgpd08b7z3xnmyxrrc-python3.14-click-8.3.1/lib/python3.14/site-packages/click/core.py:1223: UserWarning: The parameter --prefix is used more than once. Remove its duplicate as parameters should be unique.
    parser = self.make_parser(ctx)

tests/commands/test_git.py::test_git_cli
  /nix/store/b9m0dhxajgyaf3cgpd08b7z3xnmyxrrc-python3.14-click-8.3.1/lib/python3.14/site-packages/click/core.py:1216: UserWarning: The parameter --prefix is used more than once. Remove its duplicate as parameters should be unique.
    self.parse_args(ctx, args)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/commands/test_git.py::test_git_cli - FileNotFoundError: Command not found: &#x27;init&#x27;
= 1 failed, 224 passed, 6 skipped, 1 deselected, 9 xfailed, 12 warnings in 34.47s =</pre>

python314Packages.pyeclib
<pre>test/test_pyeclib_cli.py:210: AssertionError
=============================== warnings summary ===============================
test/test_pyeclib_api.py::TestPyECLibDriver::test_valid_ec_types
  /nix/build/nix-92515-2541243533/source/test/test_pyeclib_api.py:166: FutureWarning: Jerasure support is deprecated and may be removed in a future release
    ECDriver(k=_k, m=_m, ec_type=_type, validate=True)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_pyeclib_api.py::TestPyECLibDriver::test_attribute_error_in_the_error_handling - AssertionError: 0 not greater than 0
FAILED test/test_pyeclib_api.py::TestPyECLibDriver::test_import_error_in_the_error_handling - AssertionError: 0 not greater than 0
FAILED test/test_pyeclib_c.py::TestPyECLib::test_destroy - pyeclib.ec_iface.ECBackendInstanceNotAvailable: pyeclib_c_init ERROR: Backe...
FAILED test/test_pyeclib_c.py::TestPyECLib::test_destroy_one_leaves_other_usable - pyeclib.ec_iface.ECBackendInstanceNotAvailable: pyeclib_c_init ERROR: Backe...
FAILED test/test_pyeclib_cli.py::TestList::test_list - AssertionError: Items in the second set but not the first:
FAILED test/test_pyeclib_cli.py::TestList::test_list_available - AssertionError: False is not true
FAILED test/test_pyeclib_cli.py::TestList::test_list_available_abbreviation - AssertionError: False is not true
FAILED test/test_pyeclib_cli.py::TestList::test_list_multiple_mixed_status - AssertionError: Lists differ: [[&#x27;liberasurecode_rs_vand&#x27;, &#x27;missing&#x27;], [&#x27;mis...
FAILED test/test_pyeclib_cli.py::TestList::test_list_one - AssertionError: Lists differ: [[&#x27;liberasurecode_rs_vand&#x27;, &#x27;missing&#x27;]] != [[...
FAILED test/test_pyeclib_cli.py::TestCheck::test_check_available - AssertionError: &#x27;liberasurecode_rs_vand is available\n&#x27; != &#x27;liberasurecode_...
FAILED test/test_pyeclib_cli.py::TestCheck::test_check_quiet_available - AssertionError: 1 != 0
===== 11 failed, 30 passed, 14 skipped, 1 deselected, 1 warning in 19.59s ======</pre>

python314Packages.python-openstackclient
<pre>

======
Totals
======
Ran: 2744 tests in 56.0824 sec.
 - Passed: 2742
 - Skipped: 0
 - Expected Fail: 0
 - Unexpected Success: 0
 - Failed: 2
Sum of execute time for each test: 130.8082 sec.

==============
Worker Balance
==============
 - Worker 0 (809 tests) =&gt; 0:00:37.290177
 - Worker 1 (1025 tests) =&gt; 0:00:55.667096
 - Worker 2 (910 tests) =&gt; 0:00:42.518669</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 28 packages failed to build:

- fromager
- fromager.dist
- papis (python313Packages.papis)
- papis.dist (python313Packages.papis.dist)
- python313Packages.pyeclib
- python313Packages.pyeclib.dist
- python313Packages.swift
- python313Packages.swift.dist
- python314Packages.papis
- python314Packages.papis.dist
- python314Packages.pyeclib
- python314Packages.pyeclib.dist
- python314Packages.python-heatclient
- python314Packages.python-heatclient.dist
- python314Packages.python-magnumclient
- python314Packages.python-magnumclient.dist
- python314Packages.python-neutronclient
- python314Packages.python-neutronclient.dist
- python314Packages.python-octaviaclient
- python314Packages.python-octaviaclient.dist
- python314Packages.python-openstackclient
- python314Packages.python-openstackclient.dist
- python314Packages.python-troveclient
- python314Packages.python-troveclient.dist
- python314Packages.swift
- python314Packages.swift.dist
- python314Packages.virtualenvwrapper
- python314Packages.virtualenvwrapper.dist

  :white_check_mark: 225 packages built:

- bandit (python313Packages.bandit)
- bandit.dist (python313Packages.bandit.dist)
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
- localstack
- localstack.dist
- magnumclient (python313Packages.python-magnumclient)
- magnumclient.dist (python313Packages.python-magnumclient.dist)
- manilaclient (python313Packages.python-manilaclient)
- manilaclient.dist (python313Packages.python-manilaclient.dist)
- mistralclient (python313Packages.python-mistralclient)
- mistralclient.dist (python313Packages.python-mistralclient.dist)
- mpvScripts.autosub
- neutronclient (python313Packages.python-neutronclient)
- neutronclient.dist (python313Packages.python-neutronclient.dist)
- nox
- nox.dist
- openstackclient (python313Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python313Packages.python-openstackclient.dist)
- python313Packages.bugwarrior
- python313Packages.bugwarrior.dist
- python313Packages.cliff
- python313Packages.cliff.dist
- python313Packages.concord232
- python313Packages.concord232.dist
- python313Packages.doc8
- python313Packages.doc8.dist
- python313Packages.dogpile-cache
- python313Packages.dogpile-cache.dist
- python313Packages.hacking
- python313Packages.hacking.dist
- python313Packages.keystoneauth1
- python313Packages.keystoneauth1.dist
- python313Packages.localstack-ext
- python313Packages.localstack-ext.dist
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
- python313Packages.plux
- python313Packages.plux.dist
- python313Packages.pyghmi
- python313Packages.pyghmi.dist
- python313Packages.pynx584
- python313Packages.pynx584.dist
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
- python313Packages.qiskit
- python313Packages.qiskit.dist
- python313Packages.stestr
- python313Packages.stestr.dist
- python313Packages.stevedore
- python313Packages.stevedore.dist
- python313Packages.subliminal
- python313Packages.subliminal.dist
- python313Packages.tempest
- python313Packages.tempest.dist
- python313Packages.tern
- python313Packages.tern.dist
- python313Packages.virtualenvwrapper
- python313Packages.virtualenvwrapper.dist
- python314Packages.bandit
- python314Packages.bandit.dist
- python314Packages.bugwarrior
- python314Packages.bugwarrior.dist
- python314Packages.cliff
- python314Packages.cliff.dist
- python314Packages.concord232
- python314Packages.concord232.dist
- python314Packages.doc8
- python314Packages.doc8.dist
- python314Packages.dogpile-cache
- python314Packages.dogpile-cache.dist
- python314Packages.hacking
- python314Packages.hacking.dist
- python314Packages.jenkins-job-builder
- python314Packages.jenkins-job-builder.dist
- python314Packages.keystoneauth1
- python314Packages.keystoneauth1.dist
- python314Packages.localstack-ext
- python314Packages.localstack-ext.dist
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
- python314Packages.osprofiler
- python314Packages.osprofiler.dist
- python314Packages.plux
- python314Packages.plux.dist
- python314Packages.pyghmi
- python314Packages.pyghmi.dist
- python314Packages.pynx584
- python314Packages.pynx584.dist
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
- python314Packages.python-ironicclient
- python314Packages.python-ironicclient.dist
- python314Packages.python-jenkins
- python314Packages.python-jenkins.dist
- python314Packages.python-keystoneclient
- python314Packages.python-keystoneclient.dist
- python314Packages.python-manilaclient
- python314Packages.python-manilaclient.dist
- python314Packages.python-mistralclient
- python314Packages.python-mistralclient.dist
- python314Packages.python-novaclient
- python314Packages.python-novaclient.dist
- python314Packages.python-swiftclient
- python314Packages.python-swiftclient.dist
- python314Packages.python-watcherclient
- python314Packages.python-watcherclient.dist
- python314Packages.python-zaqarclient
- python314Packages.python-zaqarclient.dist
- python314Packages.python-zunclient
- python314Packages.python-zunclient.dist
- python314Packages.qiskit
- python314Packages.qiskit.dist
- python314Packages.stestr
- python314Packages.stestr.dist
- python314Packages.stevedore
- python314Packages.stevedore.dist
- python314Packages.subliminal
- python314Packages.subliminal.dist
- python314Packages.tempest
- python314Packages.tempest.dist
- python314Packages.tern
- python314Packages.tern.dist
- reno
- reno.dist
- rucio
- rucio.dist

---

Error logs: `aarch64-darwin`

fromager
<pre>DEBUG    fromager.packagesettings:packagesettings.py:913 test-pkg: max_num_job_cores=1, cpu_cores_per_job=4, cpu_count=3
DEBUG    fromager.packagesettings:packagesettings.py:921 test-pkg: max_num_jobs_memory=1, memory_per_job_gb=4.0, free_memory=3.0 GiB
DEBUG    fromager.packagesettings:packagesettings.py:929 test-pkg: parallel builds parallel_builds=1 (free_memory=3.0 GiB, cpu_count=3, max_jobs=1)
DEBUG    fromager.build_environment:build_environment.py:174 creating build environment in /nix/build/nix-3157-188747787/pytest-of-_nixbld3/pytest-0/test_pbi_test_pkg_extra_enviro0/build-3.13.11
DEBUG    fromager.external_commands:external_commands.py:73 running:  uv venv --verbose --python /nix/store/qzgxkh5rnlswnj5ywhag0djwvn83kr3r-python3-3.13.11/bin/python3.13 --no-project /nix/build/nix-3157-188747787/pytest-of-_nixbld3/pytest-0/test_pbi_test_pkg_extra_enviro0/build-3.13.11 in .
ERROR    fromager.external_commands:external_commands.py:102 [&#x27;uv&#x27;, &#x27;venv&#x27;, &#x27;--verbose&#x27;, &#x27;--python&#x27;, &#x27;/nix/store/qzgxkh5rnlswnj5ywhag0djwvn83kr3r-python3-3.13.11/bin/python3.13&#x27;, &#x27;--no-project&#x27;, &#x27;/nix/build/nix-3157-188747787/pytest-of-_nixbld3/pytest-0/test_pbi_test_pkg_extra_enviro0/build-3.13.11&#x27;] failed with DEBUG uv 0.9.26
DEBUG Acquired shared lock for `/nix/build/nix-3157-188747787/.home/.cache/uv`
DEBUG Using Python request `/nix/store/qzgxkh5rnlswnj5ywhag0djwvn83kr3r-python3-3.13.11/bin/python3.13` from explicit request
DEBUG Using request timeout of 30s

thread &#x27;main2&#x27; (31679) panicked at /nix/var/nix/builds/nix-38216-2352588767/uv-0.9.26-vendor/system-configuration-0.6.1/src/dynamic_store.rs:154:1:
Attempted to create a NULL object.
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
DEBUG Released lock at `/nix/build/nix-3157-188747787/.home/.cache/uv/.lock`

thread &#x27;main&#x27; (31629) panicked at /nix/var/nix/builds/nix-38216-2352588767/source/crates/uv/src/lib.rs:2648:10:
Tokio executor failed, was there a panic?: Any { .. }
=========================== short test summary info ============================
FAILED tests/test_packagesettings.py::test_pbi_test_pkg_extra_environ - subprocess.CalledProcessError: Command &#x27;[&#x27;uv&#x27;, &#x27;venv&#x27;, &#x27;--verbose&#x27;, &#x27;--pyth...
============ 1 failed, 288 passed, 1 skipped, 4 deselected in 5.17s ============</pre>

papis
<pre>tests/commands/test_edit.py::test_edit_run
  /nix/store/lfv9qivbybw7nzq8bgzr6ssk2zgn9nz7-python3.13-stevedore-5.6.0/lib/python3.13/site-packages/stevedore/extension.py:187: DeprecationWarning: The verify_requirements argument is now a no-op and is deprecated for removal. Remove the argument from calls.
    warnings.warn(

../../../store/znmsw270qla0wancc78w2vm71bkin5h2-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/assertion/rewrite.py:186
  /nix/store/znmsw270qla0wancc78w2vm71bkin5h2-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/assertion/rewrite.py:186: UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html. The pkg_resources package is slated for removal as early as 2025-11-30. Refrain from using this package or pin to Setuptools&lt;81.
    exec(co, module.__dict__)

tests/commands/test_git.py::test_git_cli
  /nix/store/nlvajmiq1nwji4bzcz6r5q7y571khj05-python3.13-click-8.3.1/lib/python3.13/site-packages/click/core.py:1223: UserWarning: The parameter --prefix is used more than once. Remove its duplicate as parameters should be unique.
    parser = self.make_parser(ctx)

tests/commands/test_git.py::test_git_cli
  /nix/store/nlvajmiq1nwji4bzcz6r5q7y571khj05-python3.13-click-8.3.1/lib/python3.13/site-packages/click/core.py:1216: UserWarning: The parameter --prefix is used more than once. Remove its duplicate as parameters should be unique.
    self.parse_args(ctx, args)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/commands/test_git.py::test_git_cli - FileNotFoundError: Command not found: &#x27;init&#x27;
= 1 failed, 224 passed, 6 skipped, 1 deselected, 9 xfailed, 12 warnings in 8.80s =</pre>

python313Packages.pyeclib
<pre>test/test_pyeclib_cli.py:210: AssertionError
=============================== warnings summary ===============================
test/test_pyeclib_api.py::TestPyECLibDriver::test_valid_ec_types
  /nix/build/nix-3157-188747783/source/test/test_pyeclib_api.py:166: FutureWarning: Jerasure support is deprecated and may be removed in a future release
    ECDriver(k=_k, m=_m, ec_type=_type, validate=True)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_pyeclib_api.py::TestPyECLibDriver::test_attribute_error_in_the_error_handling - AssertionError: 0 not greater than 0
FAILED test/test_pyeclib_api.py::TestPyECLibDriver::test_import_error_in_the_error_handling - AssertionError: 0 not greater than 0
FAILED test/test_pyeclib_c.py::TestPyECLib::test_destroy - pyeclib.ec_iface.ECBackendInstanceNotAvailable: pyeclib_c_init ERROR: Backe...
FAILED test/test_pyeclib_c.py::TestPyECLib::test_destroy_one_leaves_other_usable - pyeclib.ec_iface.ECBackendInstanceNotAvailable: pyeclib_c_init ERROR: Backe...
FAILED test/test_pyeclib_cli.py::TestList::test_list - AssertionError: Items in the second set but not the first:
FAILED test/test_pyeclib_cli.py::TestList::test_list_available - AssertionError: False is not true
FAILED test/test_pyeclib_cli.py::TestList::test_list_available_abbreviation - AssertionError: False is not true
FAILED test/test_pyeclib_cli.py::TestList::test_list_multiple_mixed_status - AssertionError: Lists differ: [[&#x27;liberasurecode_rs_vand&#x27;, &#x27;missing&#x27;], [&#x27;mis...
FAILED test/test_pyeclib_cli.py::TestList::test_list_one - AssertionError: Lists differ: [[&#x27;liberasurecode_rs_vand&#x27;, &#x27;missing&#x27;]] != [[...
FAILED test/test_pyeclib_cli.py::TestCheck::test_check_available - AssertionError: &#x27;liberasurecode_rs_vand is available\n&#x27; != &#x27;liberasurecode_...
FAILED test/test_pyeclib_cli.py::TestCheck::test_check_quiet_available - AssertionError: 1 != 0
====== 11 failed, 30 passed, 14 skipped, 1 deselected, 1 warning in 5.36s ======</pre>

python314Packages.papis
<pre>tests/commands/test_edit.py::test_edit_run
  /nix/store/baysga8hpncixk8fl88rk9nfzfdxk358-python3.14-stevedore-5.6.0/lib/python3.14/site-packages/stevedore/extension.py:187: DeprecationWarning: The verify_requirements argument is now a no-op and is deprecated for removal. Remove the argument from calls.
    warnings.warn(

../../../store/llvg51whcixrnj59i1by6dig8dgp3wnh-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/assertion/rewrite.py:186
  /nix/store/llvg51whcixrnj59i1by6dig8dgp3wnh-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/assertion/rewrite.py:186: UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html. The pkg_resources package is slated for removal as early as 2025-11-30. Refrain from using this package or pin to Setuptools&lt;81.
    exec(co, module.__dict__)

tests/commands/test_git.py::test_git_cli
  /nix/store/xwh334xxxaxpm6cls76ycjrm9i5nv6np-python3.14-click-8.3.1/lib/python3.14/site-packages/click/core.py:1223: UserWarning: The parameter --prefix is used more than once. Remove its duplicate as parameters should be unique.
    parser = self.make_parser(ctx)

tests/commands/test_git.py::test_git_cli
  /nix/store/xwh334xxxaxpm6cls76ycjrm9i5nv6np-python3.14-click-8.3.1/lib/python3.14/site-packages/click/core.py:1216: UserWarning: The parameter --prefix is used more than once. Remove its duplicate as parameters should be unique.
    self.parse_args(ctx, args)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/commands/test_git.py::test_git_cli - FileNotFoundError: Command not found: &#x27;init&#x27;
= 1 failed, 224 passed, 6 skipped, 1 deselected, 9 xfailed, 12 warnings in 21.84s =</pre>

python314Packages.pyeclib
<pre>test/test_pyeclib_cli.py:210: AssertionError
=============================== warnings summary ===============================
test/test_pyeclib_api.py::TestPyECLibDriver::test_valid_ec_types
  /nix/build/nix-3157-188747786/source/test/test_pyeclib_api.py:166: FutureWarning: Jerasure support is deprecated and may be removed in a future release
    ECDriver(k=_k, m=_m, ec_type=_type, validate=True)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_pyeclib_api.py::TestPyECLibDriver::test_attribute_error_in_the_error_handling - AssertionError: 0 not greater than 0
FAILED test/test_pyeclib_api.py::TestPyECLibDriver::test_import_error_in_the_error_handling - AssertionError: 0 not greater than 0
FAILED test/test_pyeclib_c.py::TestPyECLib::test_destroy - pyeclib.ec_iface.ECBackendInstanceNotAvailable: pyeclib_c_init ERROR: Backe...
FAILED test/test_pyeclib_c.py::TestPyECLib::test_destroy_one_leaves_other_usable - pyeclib.ec_iface.ECBackendInstanceNotAvailable: pyeclib_c_init ERROR: Backe...
FAILED test/test_pyeclib_cli.py::TestList::test_list - AssertionError: Items in the second set but not the first:
FAILED test/test_pyeclib_cli.py::TestList::test_list_available - AssertionError: False is not true
FAILED test/test_pyeclib_cli.py::TestList::test_list_available_abbreviation - AssertionError: False is not true
FAILED test/test_pyeclib_cli.py::TestList::test_list_multiple_mixed_status - AssertionError: Lists differ: [[&#x27;liberasurecode_rs_vand&#x27;, &#x27;missing&#x27;], [&#x27;mis...
FAILED test/test_pyeclib_cli.py::TestList::test_list_one - AssertionError: Lists differ: [[&#x27;liberasurecode_rs_vand&#x27;, &#x27;missing&#x27;]] != [[...
FAILED test/test_pyeclib_cli.py::TestCheck::test_check_available - AssertionError: &#x27;liberasurecode_rs_vand is available\n&#x27; != &#x27;liberasurecode_...
FAILED test/test_pyeclib_cli.py::TestCheck::test_check_quiet_available - AssertionError: 1 != 0
====== 11 failed, 30 passed, 14 skipped, 1 deselected, 1 warning in 2.57s ======</pre>

python314Packages.python-openstackclient
<pre>

======
Totals
======
Ran: 2744 tests in 78.4903 sec.
 - Passed: 2742
 - Skipped: 0
 - Expected Fail: 0
 - Unexpected Success: 0
 - Failed: 2
Sum of execute time for each test: 198.7871 sec.

==============
Worker Balance
==============
 - Worker 0 (809 tests) =&gt; 0:01:04.046417
 - Worker 1 (1025 tests) =&gt; 0:01:17.893193
 - Worker 2 (910 tests) =&gt; 0:01:06.546908</pre>
