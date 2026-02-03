From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{autopage,python-openstackclient}: fixes (including python 3.14)
Date: Tue, 03 Feb 2026 19:59:57 +0000
Message-ID: <486641.c3843366086@nixpkgs.nixlore.dev>
In-Reply-To: <486641@nixpkgs.nixlore.dev>
References: <486641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486641#issuecomment-3843366086
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 486641`
Commit: `ec0f456ce4de88a62f6957559f90ef8c63a570d2`

---
### `aarch64-darwin`

  :x: 14 packages failed to build:

- heatclient (python313Packages.python-heatclient)
- heatclient.dist (python313Packages.python-heatclient.dist)
- magnumclient (python313Packages.python-magnumclient)
- magnumclient.dist (python313Packages.python-magnumclient.dist)
- openstackclient-full
- openstackclient-full.dist
- troveclient (python313Packages.python-troveclient)
- troveclient.dist (python313Packages.python-troveclient.dist)
- python314Packages.python-heatclient
- python314Packages.python-heatclient.dist
- python314Packages.python-magnumclient
- python314Packages.python-magnumclient.dist
- python314Packages.python-troveclient
- python314Packages.python-troveclient.dist

  :white_check_mark: 170 packages built:

- barbicanclient (python313Packages.python-barbicanclient)
- barbicanclient.dist (python313Packages.python-barbicanclient.dist)
- bashate
- bashate.dist
- glanceclient (python313Packages.python-glanceclient)
- glanceclient.dist (python313Packages.python-glanceclient.dist)
- html5validator
- html5validator.dist
- ironicclient (python313Packages.python-ironicclient)
- ironicclient.dist (python313Packages.python-ironicclient.dist)
- jenkins-job-builder (python313Packages.jenkins-job-builder)
- jenkins-job-builder.dist (python313Packages.jenkins-job-builder.dist)
- kolla
- kolla.dist
- manilaclient (python313Packages.python-manilaclient)
- manilaclient.dist (python313Packages.python-manilaclient.dist)
- mistralclient (python313Packages.python-mistralclient)
- mistralclient.dist (python313Packages.python-mistralclient.dist)
- neutronclient (python313Packages.python-neutronclient)
- neutronclient.dist (python313Packages.python-neutronclient.dist)
- openstackclient (python313Packages.python-openstackclient)
- openstackclient.dist (python313Packages.python-openstackclient.dist)
- python313Packages.autopage
- python313Packages.autopage.dist
- python313Packages.cliff
- python313Packages.cliff.dist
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
- python314Packages.autopage
- python314Packages.autopage.dist
- python314Packages.cliff
- python314Packages.cliff.dist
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
- python314Packages.python-neutronclient
- python314Packages.python-neutronclient.dist
- python314Packages.python-novaclient
- python314Packages.python-novaclient.dist
- python314Packages.python-octaviaclient
- python314Packages.python-octaviaclient.dist
- python314Packages.python-openstackclient
- python314Packages.python-openstackclient.dist
- python314Packages.python-swiftclient
- python314Packages.python-swiftclient.dist
- python314Packages.python-watcherclient
- python314Packages.python-watcherclient.dist
- python314Packages.python-zaqarclient
- python314Packages.python-zaqarclient.dist
- python314Packages.python-zunclient
- python314Packages.python-zunclient.dist
- python314Packages.stestr
- python314Packages.stestr.dist
- python314Packages.tempest
- python314Packages.tempest.dist
- reno
- reno.dist

---

Error logs: `aarch64-darwin`

heatclient
<pre>
=========================
Failures during discovery
=========================
--- import errors ---
Failed to import test module: heatclient.tests.unit.osc.v1.test_stack
Traceback (most recent call last):
  File &quot;/nix/store/qzgxkh5rnlswnj5ywhag0djwvn83kr3r-python3-3.13.11/lib/python3.13/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
  File &quot;/nix/store/qzgxkh5rnlswnj5ywhag0djwvn83kr3r-python3-3.13.11/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/nix/var/nix/builds/nix-build-python3.13-python-heatclient-5.0.0.drv-0/b/python_heatclient-5.0.0/heatclient/tests/unit/osc/v1/test_stack.py&quot;, line 25, in &lt;module&gt;
    from heatclient.osc.v1 import stack
  File &quot;/nix/var/nix/builds/nix-build-python3.13-python-heatclient-5.0.0.drv-0/b/python_heatclient-5.0.0/heatclient/osc/v1/stack.py&quot;, line 19, in &lt;module&gt;
    from openstackclient.identity import common as identity_common
ModuleNotFoundError: No module named &#x27;openstackclient.identity&#x27;

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

magnumclient
<pre>    from openstackclient.tests.unit import fakes
ModuleNotFoundError: No module named &#x27;openstackclient.tests&#x27;

Failed to import test module: magnumclient.tests.osc.unit.v1.test_stats
Traceback (most recent call last):
  File &quot;/nix/store/qzgxkh5rnlswnj5ywhag0djwvn83kr3r-python3-3.13.11/lib/python3.13/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
  File &quot;/nix/store/qzgxkh5rnlswnj5ywhag0djwvn83kr3r-python3-3.13.11/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/nix/var/nix/builds/nix-build-python3.13-python-magnumclient-4.9.0.drv-0/b/source/magnumclient/tests/osc/unit/v1/test_stats.py&quot;, line 18, in &lt;module&gt;
    from magnumclient.tests.osc.unit.v1 import fakes as magnum_fakes
  File &quot;/nix/var/nix/builds/nix-build-python3.13-python-magnumclient-4.9.0.drv-0/b/source/magnumclient/tests/osc/unit/v1/fakes.py&quot;, line 20, in &lt;module&gt;
    from magnumclient.tests.osc.unit import osc_utils
  File &quot;/nix/var/nix/builds/nix-build-python3.13-python-magnumclient-4.9.0.drv-0/b/source/magnumclient/tests/osc/unit/osc_utils.py&quot;, line 21, in &lt;module&gt;
    from openstackclient.tests.unit import fakes
ModuleNotFoundError: No module named &#x27;openstackclient.tests&#x27;

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

troveclient
<pre>    from troveclient import utils
  File &quot;/nix/var/nix/builds/nix-build-python3.13-python-troveclient-8.9.0.drv-0/b/source/troveclient/utils.py&quot;, line 22, in &lt;module&gt;
    from openstackclient.identity import common as identity_common
ModuleNotFoundError: No module named &#x27;openstackclient.identity&#x27;

Failed to import test module: troveclient.tests.test_utils
Traceback (most recent call last):
  File &quot;/nix/store/qzgxkh5rnlswnj5ywhag0djwvn83kr3r-python3-3.13.11/lib/python3.13/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
  File &quot;/nix/store/qzgxkh5rnlswnj5ywhag0djwvn83kr3r-python3-3.13.11/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/nix/var/nix/builds/nix-build-python3.13-python-troveclient-8.9.0.drv-0/b/source/troveclient/tests/test_utils.py&quot;, line 22, in &lt;module&gt;
    from troveclient import utils
  File &quot;/nix/var/nix/builds/nix-build-python3.13-python-troveclient-8.9.0.drv-0/b/source/troveclient/utils.py&quot;, line 22, in &lt;module&gt;
    from openstackclient.identity import common as identity_common
ModuleNotFoundError: No module named &#x27;openstackclient.identity&#x27;

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

python314Packages.python-heatclient
<pre>
=========================
Failures during discovery
=========================
--- import errors ---
Failed to import test module: heatclient.tests.unit.osc.v1.test_stack
Traceback (most recent call last):
  File &quot;/nix/store/8bwmgvfcyys3kfia055ih7gask3fid7s-python3-3.14.2/lib/python3.14/unittest/loader.py&quot;, line 426, in _find_test_path
    module = self._get_module_from_name(name)
  File &quot;/nix/store/8bwmgvfcyys3kfia055ih7gask3fid7s-python3-3.14.2/lib/python3.14/unittest/loader.py&quot;, line 367, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/nix/var/nix/builds/nix-build-python3.14-python-heatclient-5.0.0.drv-0/b/python_heatclient-5.0.0/heatclient/tests/unit/osc/v1/test_stack.py&quot;, line 25, in &lt;module&gt;
    from heatclient.osc.v1 import stack
  File &quot;/nix/var/nix/builds/nix-build-python3.14-python-heatclient-5.0.0.drv-0/b/python_heatclient-5.0.0/heatclient/osc/v1/stack.py&quot;, line 19, in &lt;module&gt;
    from openstackclient.identity import common as identity_common
ModuleNotFoundError: No module named &#x27;openstackclient.identity&#x27;

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

python314Packages.python-magnumclient
<pre>    from openstackclient.tests.unit import fakes
ModuleNotFoundError: No module named &#x27;openstackclient.tests&#x27;

Failed to import test module: magnumclient.tests.osc.unit.v1.test_stats
Traceback (most recent call last):
  File &quot;/nix/store/8bwmgvfcyys3kfia055ih7gask3fid7s-python3-3.14.2/lib/python3.14/unittest/loader.py&quot;, line 426, in _find_test_path
    module = self._get_module_from_name(name)
  File &quot;/nix/store/8bwmgvfcyys3kfia055ih7gask3fid7s-python3-3.14.2/lib/python3.14/unittest/loader.py&quot;, line 367, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/nix/var/nix/builds/nix-build-python3.14-python-magnumclient-4.9.0.drv-0/b/source/magnumclient/tests/osc/unit/v1/test_stats.py&quot;, line 18, in &lt;module&gt;
    from magnumclient.tests.osc.unit.v1 import fakes as magnum_fakes
  File &quot;/nix/var/nix/builds/nix-build-python3.14-python-magnumclient-4.9.0.drv-0/b/source/magnumclient/tests/osc/unit/v1/fakes.py&quot;, line 20, in &lt;module&gt;
    from magnumclient.tests.osc.unit import osc_utils
  File &quot;/nix/var/nix/builds/nix-build-python3.14-python-magnumclient-4.9.0.drv-0/b/source/magnumclient/tests/osc/unit/osc_utils.py&quot;, line 21, in &lt;module&gt;
    from openstackclient.tests.unit import fakes
ModuleNotFoundError: No module named &#x27;openstackclient.tests&#x27;

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

python314Packages.python-troveclient
<pre>    from troveclient import utils
  File &quot;/nix/var/nix/builds/nix-build-python3.14-python-troveclient-8.9.0.drv-0/b/source/troveclient/utils.py&quot;, line 22, in &lt;module&gt;
    from openstackclient.identity import common as identity_common
ModuleNotFoundError: No module named &#x27;openstackclient.identity&#x27;

Failed to import test module: troveclient.tests.test_utils
Traceback (most recent call last):
  File &quot;/nix/store/8bwmgvfcyys3kfia055ih7gask3fid7s-python3-3.14.2/lib/python3.14/unittest/loader.py&quot;, line 426, in _find_test_path
    module = self._get_module_from_name(name)
  File &quot;/nix/store/8bwmgvfcyys3kfia055ih7gask3fid7s-python3-3.14.2/lib/python3.14/unittest/loader.py&quot;, line 367, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/nix/var/nix/builds/nix-build-python3.14-python-troveclient-8.9.0.drv-0/b/source/troveclient/tests/test_utils.py&quot;, line 22, in &lt;module&gt;
    from troveclient import utils
  File &quot;/nix/var/nix/builds/nix-build-python3.14-python-troveclient-8.9.0.drv-0/b/source/troveclient/utils.py&quot;, line 22, in &lt;module&gt;
    from openstackclient.identity import common as identity_common
ModuleNotFoundError: No module named &#x27;openstackclient.identity&#x27;

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>
