From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: clean up failing tests in openstack packages
Date: Wed, 05 Aug 2026 15:02:50 +0000
Message-ID: <549548.c5193480754@nixpkgs.nixlore.dev>
In-Reply-To: <549548@nixpkgs.nixlore.dev>
References: <549548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549548#issuecomment-5193480754
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 549548`
Commit: `2525a41414625e01ee5a2a9548d8d82a8ae40383`

---

### `x86_64-linux`

  :x: 3 packages failed to build:

- jenkins-job-builder
- python313Packages.jenkins-job-builder
- python314Packages.jenkins-job-builder

  :white_check_mark: 90 packages built:

- barbicanclient
- glanceclient
- heatclient
- ironicclient
- kolla
- magnumclient
- manilaclient
- mistralclient
- neutronclient
- openstackclient
- openstackclient-full
- prowler
- python313Packages.aodhclient
- python313Packages.keystoneauth1
- python313Packages.openstacksdk
- python313Packages.os-client-config
- python313Packages.osc-lib
- python313Packages.osc-placement
- python313Packages.oslo-concurrency
- python313Packages.oslo-config
- python313Packages.oslo-db
- python313Packages.oslo-i18n
- python313Packages.oslo-log
- python313Packages.oslo-metrics
- python313Packages.oslo-serialization
- python313Packages.oslo-utils
- python313Packages.osprofiler
- python313Packages.otcextensions
- python313Packages.python-barbicanclient
- python313Packages.python-cinderclient
- python313Packages.python-designateclient
- python313Packages.python-glanceclient
- python313Packages.python-heatclient
- python313Packages.python-ironicclient
- python313Packages.python-jenkins
- python313Packages.python-keystoneclient
- python313Packages.python-magnumclient
- python313Packages.python-manilaclient
- python313Packages.python-mistralclient
- python313Packages.python-neutronclient
- python313Packages.python-novaclient
- python313Packages.python-octaviaclient
- python313Packages.python-openstackclient
- python313Packages.python-swiftclient
- python313Packages.python-troveclient
- python313Packages.python-watcherclient
- python313Packages.python-zaqarclient
- python313Packages.python-zunclient
- python313Packages.tempest
- python314Packages.aodhclient
- python314Packages.keystoneauth1
- python314Packages.openstacksdk
- python314Packages.os-client-config
- python314Packages.osc-lib
- python314Packages.osc-placement
- python314Packages.oslo-concurrency
- python314Packages.oslo-config
- python314Packages.oslo-db
- python314Packages.oslo-i18n
- python314Packages.oslo-log
- python314Packages.oslo-metrics
- python314Packages.oslo-serialization
- python314Packages.oslo-utils
- python314Packages.osprofiler
- python314Packages.otcextensions
- python314Packages.python-barbicanclient
- python314Packages.python-cinderclient
- python314Packages.python-designateclient
- python314Packages.python-glanceclient
- python314Packages.python-heatclient
- python314Packages.python-ironicclient
- python314Packages.python-jenkins
- python314Packages.python-keystoneclient
- python314Packages.python-magnumclient
- python314Packages.python-manilaclient
- python314Packages.python-mistralclient
- python314Packages.python-neutronclient
- python314Packages.python-novaclient
- python314Packages.python-octaviaclient
- python314Packages.python-openstackclient
- python314Packages.python-swiftclient
- python314Packages.python-troveclient
- python314Packages.python-watcherclient
- python314Packages.python-zaqarclient
- python314Packages.python-zunclient
- python314Packages.tempest
- swiftclient
- troveclient
- watcherclient
- zunclient

---

### `aarch64-darwin`

  :x: 8 packages failed to build:

- glanceclient
- jenkins-job-builder
- python313Packages.jenkins-job-builder
- python313Packages.os-client-config
- python313Packages.python-glanceclient
- python314Packages.jenkins-job-builder
- python314Packages.os-client-config
- python314Packages.python-glanceclient

  :white_check_mark: 85 packages built:

- barbicanclient
- heatclient
- ironicclient
- kolla
- magnumclient
- manilaclient
- mistralclient
- neutronclient
- openstackclient
- openstackclient-full
- prowler
- python313Packages.aodhclient
- python313Packages.keystoneauth1
- python313Packages.openstacksdk
- python313Packages.osc-lib
- python313Packages.osc-placement
- python313Packages.oslo-concurrency
- python313Packages.oslo-config
- python313Packages.oslo-db
- python313Packages.oslo-i18n
- python313Packages.oslo-log
- python313Packages.oslo-metrics
- python313Packages.oslo-serialization
- python313Packages.oslo-utils
- python313Packages.osprofiler
- python313Packages.otcextensions
- python313Packages.python-barbicanclient
- python313Packages.python-cinderclient
- python313Packages.python-designateclient
- python313Packages.python-heatclient
- python313Packages.python-ironicclient
- python313Packages.python-jenkins
- python313Packages.python-keystoneclient
- python313Packages.python-magnumclient
- python313Packages.python-manilaclient
- python313Packages.python-mistralclient
- python313Packages.python-neutronclient
- python313Packages.python-novaclient
- python313Packages.python-octaviaclient
- python313Packages.python-openstackclient
- python313Packages.python-swiftclient
- python313Packages.python-troveclient
- python313Packages.python-watcherclient
- python313Packages.python-zaqarclient
- python313Packages.python-zunclient
- python313Packages.tempest
- python314Packages.aodhclient
- python314Packages.keystoneauth1
- python314Packages.openstacksdk
- python314Packages.osc-lib
- python314Packages.osc-placement
- python314Packages.oslo-concurrency
- python314Packages.oslo-config
- python314Packages.oslo-db
- python314Packages.oslo-i18n
- python314Packages.oslo-log
- python314Packages.oslo-metrics
- python314Packages.oslo-serialization
- python314Packages.oslo-utils
- python314Packages.osprofiler
- python314Packages.otcextensions
- python314Packages.python-barbicanclient
- python314Packages.python-cinderclient
- python314Packages.python-designateclient
- python314Packages.python-heatclient
- python314Packages.python-ironicclient
- python314Packages.python-jenkins
- python314Packages.python-keystoneclient
- python314Packages.python-magnumclient
- python314Packages.python-manilaclient
- python314Packages.python-mistralclient
- python314Packages.python-neutronclient
- python314Packages.python-novaclient
- python314Packages.python-octaviaclient
- python314Packages.python-openstackclient
- python314Packages.python-swiftclient
- python314Packages.python-troveclient
- python314Packages.python-watcherclient
- python314Packages.python-zaqarclient
- python314Packages.python-zunclient
- python314Packages.tempest
- swiftclient
- troveclient
- watcherclient
- zunclient

---

Error logs: `aarch64-darwin`

glanceclient
<pre> - Passed: 710
 - Skipped: 3
 - Expected Fail: 0
 - Unexpected Success: 0
 - Failed: 7
Sum of execute time for each test: 2.3070 sec.

==============
Worker Balance
==============
 - Worker 0 (72 tests) =&gt; 0:00:00.264843
 - Worker 1 (72 tests) =&gt; 0:00:00.175965
 - Worker 2 (72 tests) =&gt; 0:00:00.162919
 - Worker 3 (72 tests) =&gt; 0:00:00.226032
 - Worker 4 (72 tests) =&gt; 0:00:00.233258
 - Worker 5 (72 tests) =&gt; 0:00:00.288938
 - Worker 6 (72 tests) =&gt; 0:00:00.220080
 - Worker 7 (72 tests) =&gt; 0:00:00.323077
 - Worker 8 (72 tests) =&gt; 0:00:00.243783
 - Worker 9 (72 tests) =&gt; 0:00:00.232848</pre>

jenkins-job-builder
<pre>Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest
ImportError while loading conftest &#x27;/nix/var/nix/builds/nix-33074-2766249864/jenkins_job_builder-6.4.4/tests/conftest.py&#x27;.
tests/conftest.py:2: in &lt;module&gt;
    import pkg_resources
E   ModuleNotFoundError: No module named &#x27;pkg_resources&#x27;</pre>

python313Packages.jenkins-job-builder
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest
ImportError while loading conftest &#x27;/nix/var/nix/builds/nix-33074-2766229163/jenkins_job_builder-6.4.4/tests/conftest.py&#x27;.
tests/conftest.py:2: in &lt;module&gt;
    import pkg_resources
E   ModuleNotFoundError: No module named &#x27;pkg_resources&#x27;</pre>

python313Packages.python-glanceclient
<pre> - Passed: 710
 - Skipped: 3
 - Expected Fail: 0
 - Unexpected Success: 0
 - Failed: 7
Sum of execute time for each test: 5.1329 sec.

==============
Worker Balance
==============
 - Worker 0 (72 tests) =&gt; 0:00:00.599541
 - Worker 1 (72 tests) =&gt; 0:00:00.435589
 - Worker 2 (72 tests) =&gt; 0:00:00.502505
 - Worker 3 (72 tests) =&gt; 0:00:00.585019
 - Worker 4 (72 tests) =&gt; 0:00:00.332058
 - Worker 5 (72 tests) =&gt; 0:00:00.593839
 - Worker 6 (72 tests) =&gt; 0:00:00.461987
 - Worker 7 (72 tests) =&gt; 0:00:00.607078
 - Worker 8 (72 tests) =&gt; 0:00:00.608456
 - Worker 9 (72 tests) =&gt; 0:00:00.473568</pre>

python314Packages.jenkins-job-builder
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest
ImportError while loading conftest &#x27;/nix/var/nix/builds/nix-33074-2766249865/jenkins_job_builder-6.4.4/tests/conftest.py&#x27;.
tests/conftest.py:2: in &lt;module&gt;
    import pkg_resources
E   ModuleNotFoundError: No module named &#x27;pkg_resources&#x27;</pre>

python314Packages.python-glanceclient
<pre> - Passed: 710
 - Skipped: 3
 - Expected Fail: 0
 - Unexpected Success: 0
 - Failed: 7
Sum of execute time for each test: 9.6138 sec.

==============
Worker Balance
==============
 - Worker 0 (72 tests) =&gt; 0:00:01.075320
 - Worker 1 (72 tests) =&gt; 0:00:00.692574
 - Worker 2 (72 tests) =&gt; 0:00:00.823814
 - Worker 3 (72 tests) =&gt; 0:00:01.046589
 - Worker 4 (72 tests) =&gt; 0:00:01.018904
 - Worker 5 (72 tests) =&gt; 0:00:01.253789
 - Worker 6 (72 tests) =&gt; 0:00:00.938800
 - Worker 7 (72 tests) =&gt; 0:00:01.167146
 - Worker 8 (72 tests) =&gt; 0:00:01.046848
 - Worker 9 (72 tests) =&gt; 0:00:00.932178</pre>
