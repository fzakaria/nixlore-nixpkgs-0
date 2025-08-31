From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.osc-lib: 3.2.0 -> 4.1.0
Date: Sun, 31 Aug 2025 21:14:22 +0000
Message-ID: <436334.c3240415958@nixpkgs.nixlore.dev>
In-Reply-To: <436334@nixpkgs.nixlore.dev>
References: <436334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436334#issuecomment-3240415958
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 436334`
Commit: [`fd1067f1bf55b26fa653cfe2199e64781488b973`](https://github.com/NixOS/nixpkgs/commit/fd1067f1bf55b26fa653cfe2199e64781488b973) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fd1067f1bf55b26fa653cfe2199e64781488b973..pull/436334/head))
Merge: [`9cf6b903078f6effd2ce7539392d53f7abf387e6`](https://github.com/NixOS/nixpkgs/commit/9cf6b903078f6effd2ce7539392d53f7abf387e6)

Logs: https://github.com/anthonyroussel/nixpkgs-review-gha/actions/runs/17362231233

---
### `x86_64-linux`

  :x: 50 packages failed to build:

- heatclient (python313Packages.python-heatclient)
- heatclient.dist (python313Packages.python-heatclient.dist)
- ironicclient (python313Packages.python-ironicclient)
- ironicclient.dist (python313Packages.python-ironicclient.dist)
- magnumclient (python313Packages.python-magnumclient)
- magnumclient.dist (python313Packages.python-magnumclient.dist)
- mistralclient (python313Packages.python-mistralclient)
- mistralclient.dist (python313Packages.python-mistralclient.dist)
- openstackclient (python313Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python313Packages.python-openstackclient.dist)
- python312Packages.osc-placement
- python312Packages.osc-placement.dist
- python312Packages.python-designateclient
- python312Packages.python-designateclient.dist
- python312Packages.python-heatclient
- python312Packages.python-heatclient.dist
- python312Packages.python-ironicclient
- python312Packages.python-ironicclient.dist
- python312Packages.python-magnumclient
- python312Packages.python-magnumclient.dist
- python312Packages.python-mistralclient
- python312Packages.python-mistralclient.dist
- python312Packages.python-neutronclient
- python312Packages.python-neutronclient.dist
- python312Packages.python-octaviaclient
- python312Packages.python-octaviaclient.dist
- python312Packages.python-openstackclient
- python312Packages.python-openstackclient.dist
- python312Packages.python-troveclient
- python312Packages.python-troveclient.dist
- python312Packages.python-watcherclient
- python312Packages.python-watcherclient.dist
- python312Packages.python-zunclient
- python312Packages.python-zunclient.dist
- python313Packages.osc-placement
- python313Packages.osc-placement.dist
- python313Packages.python-designateclient
- python313Packages.python-designateclient.dist
- python313Packages.python-neutronclient
- python313Packages.python-neutronclient.dist
- python313Packages.python-octaviaclient
- python313Packages.python-octaviaclient.dist
- troveclient (python313Packages.python-troveclient)
- troveclient.dist (python313Packages.python-troveclient.dist)
- watcherclient (python313Packages.python-watcherclient)
- watcherclient.dist (python313Packages.python-watcherclient.dist)
- zunclient (python313Packages.python-zunclient)
- zunclient.dist (python313Packages.python-zunclient.dist)

  :white_check_mark: 16 packages built:

- manilaclient (python313Packages.python-manilaclient)
- manilaclient.dist (python313Packages.python-manilaclient.dist)
- python312Packages.osc-lib
- python312Packages.osc-lib.dist
- python312Packages.python-aodhclient
- python312Packages.python-aodhclient.dist
- python312Packages.python-manilaclient
- python312Packages.python-manilaclient.dist
- python312Packages.python-zaqarclient
- python312Packages.python-zaqarclient.dist
- python313Packages.osc-lib
- python313Packages.osc-lib.dist
- python313Packages.python-aodhclient
- python313Packages.python-aodhclient.dist
- python313Packages.python-zaqarclient
- python313Packages.python-zaqarclient.dist

---

Error logs: `x86_64-linux`

ironicclient
<pre>  File &quot;/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/build/source/ironicclient/tests/unit/osc/v1/test_baremetal_volume_connector.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.tests import utils as osctestutils
ModuleNotFoundError: No module named &#x27;osc_lib.tests&#x27;

Failed to import test module: ironicclient.tests.unit.osc.v1.test_baremetal_volume_target
Traceback (most recent call last):
  File &quot;/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
  File &quot;/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/build/source/ironicclient/tests/unit/osc/v1/test_baremetal_volume_target.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.tests import utils as osctestutils
ModuleNotFoundError: No module named &#x27;osc_lib.tests&#x27;

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

mistralclient
<pre>    from mistralclient.commands.v2 import workbooks as workbook_cmd
  File &quot;/build/source/mistralclient/commands/v2/workbooks.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.command import command
ModuleNotFoundError: No module named &#x27;osc_lib.command&#x27;

Failed to import test module: mistralclient.tests.unit.v2.test_cli_workflows
Traceback (most recent call last):
  File &quot;/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
  File &quot;/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/build/source/mistralclient/tests/unit/v2/test_cli_workflows.py&quot;, line 20, in &lt;module&gt;
    from mistralclient.commands.v2 import base as cmd_base
  File &quot;/build/source/mistralclient/commands/v2/base.py&quot;, line 21, in &lt;module&gt;
    from osc_lib.command import command
ModuleNotFoundError: No module named &#x27;osc_lib.command&#x27;

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

openstackclient
<pre>  File &quot;/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/build/python_openstackclient-8.2.0/openstackclient/tests/unit/volume/v3/test_volume_transfer_request.py&quot;, line 19, in &lt;module&gt;
    from osc_lib import utils
ImportError: cannot import name &#x27;utils&#x27; from &#x27;osc_lib&#x27; (/nix/store/5shpcdgp8zsr9qbbylkzh90hg7xygck8-python3.13-osc-lib-4.2.0/lib/python3.13/site-packages/osc_lib/__init__.py)

Failed to import test module: openstackclient.tests.unit.volume.v3.test_volume_type
Traceback (most recent call last):
  File &quot;/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
  File &quot;/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/build/python_openstackclient-8.2.0/openstackclient/tests/unit/volume/v3/test_volume_type.py&quot;, line 17, in &lt;module&gt;
    from osc_lib.cli import format_columns
ModuleNotFoundError: No module named &#x27;osc_lib.cli&#x27;

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

python312Packages.osc-placement
<pre>    from osc_placement.resources import allocation
  File &quot;/build/source/osc_placement/resources/allocation.py&quot;, line 13, in &lt;module&gt;
    from osc_lib.command import command
ModuleNotFoundError: No module named &#x27;osc_lib.command&#x27;

Failed to import test module: osc_placement.tests.unit.test_plugin
Traceback (most recent call last):
  File &quot;/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/lib/python3.12/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/lib/python3.12/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
  File &quot;/build/source/osc_placement/tests/unit/test_plugin.py&quot;, line 18, in &lt;module&gt;
    import osc_placement.plugin as plugin
  File &quot;/build/source/osc_placement/plugin.py&quot;, line 17, in &lt;module&gt;
    from osc_lib import utils
ImportError: cannot import name &#x27;utils&#x27; from &#x27;osc_lib&#x27; (/nix/store/7q41wslnrd187q7q0nvmkqrvmvxk2bj4-python3.12-osc-lib-4.2.0/lib/python3.12/site-packages/osc_lib/__init__.py)

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

python312Packages.python-designateclient
<pre>             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/lib/python3.12/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
  File &quot;/build/source/designateclient/tests/osc/v2/test_recordsets.py&quot;, line 15, in &lt;module&gt;
    from osc_lib.tests import utils
ModuleNotFoundError: No module named &#x27;osc_lib.tests&#x27;

Failed to import test module: designateclient.tests.osc.v2.test_zone
Traceback (most recent call last):
  File &quot;/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/lib/python3.12/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/lib/python3.12/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
  File &quot;/build/source/designateclient/tests/osc/v2/test_zone.py&quot;, line 15, in &lt;module&gt;
    from osc_lib.tests import utils
ModuleNotFoundError: No module named &#x27;osc_lib.tests&#x27;

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

python312Packages.python-ironicclient
<pre>             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/lib/python3.12/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
  File &quot;/build/source/ironicclient/tests/unit/osc/v1/test_baremetal_volume_connector.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.tests import utils as osctestutils
ModuleNotFoundError: No module named &#x27;osc_lib.tests&#x27;

Failed to import test module: ironicclient.tests.unit.osc.v1.test_baremetal_volume_target
Traceback (most recent call last):
  File &quot;/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/lib/python3.12/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/lib/python3.12/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
  File &quot;/build/source/ironicclient/tests/unit/osc/v1/test_baremetal_volume_target.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.tests import utils as osctestutils
ModuleNotFoundError: No module named &#x27;osc_lib.tests&#x27;

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

python312Packages.python-mistralclient
<pre>    from mistralclient.commands.v2 import workbooks as workbook_cmd
  File &quot;/build/source/mistralclient/commands/v2/workbooks.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.command import command
ModuleNotFoundError: No module named &#x27;osc_lib.command&#x27;

Failed to import test module: mistralclient.tests.unit.v2.test_cli_workflows
Traceback (most recent call last):
  File &quot;/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/lib/python3.12/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/lib/python3.12/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
  File &quot;/build/source/mistralclient/tests/unit/v2/test_cli_workflows.py&quot;, line 20, in &lt;module&gt;
    from mistralclient.commands.v2 import base as cmd_base
  File &quot;/build/source/mistralclient/commands/v2/base.py&quot;, line 21, in &lt;module&gt;
    from osc_lib.command import command
ModuleNotFoundError: No module named &#x27;osc_lib.command&#x27;

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

python312Packages.python-openstackclient
<pre>             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/lib/python3.12/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
  File &quot;/build/python_openstackclient-8.2.0/openstackclient/tests/unit/volume/v3/test_volume_transfer_request.py&quot;, line 19, in &lt;module&gt;
    from osc_lib import utils
ImportError: cannot import name &#x27;utils&#x27; from &#x27;osc_lib&#x27; (/nix/store/7q41wslnrd187q7q0nvmkqrvmvxk2bj4-python3.12-osc-lib-4.2.0/lib/python3.12/site-packages/osc_lib/__init__.py)

Failed to import test module: openstackclient.tests.unit.volume.v3.test_volume_type
Traceback (most recent call last):
  File &quot;/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/lib/python3.12/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/lib/python3.12/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
  File &quot;/build/python_openstackclient-8.2.0/openstackclient/tests/unit/volume/v3/test_volume_type.py&quot;, line 17, in &lt;module&gt;
    from osc_lib.cli import format_columns
ModuleNotFoundError: No module named &#x27;osc_lib.cli&#x27;

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

python312Packages.python-watcherclient
<pre>    from watcherclient import shell
  File &quot;/build/source/watcherclient/shell.py&quot;, line 30, in &lt;module&gt;
    from osc_lib import utils
ImportError: cannot import name &#x27;utils&#x27; from &#x27;osc_lib&#x27; (/nix/store/7q41wslnrd187q7q0nvmkqrvmvxk2bj4-python3.12-osc-lib-4.2.0/lib/python3.12/site-packages/osc_lib/__init__.py)

Failed to import test module: watcherclient.tests.unit.v1.test_strategy_shell
Traceback (most recent call last):
  File &quot;/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/lib/python3.12/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/lib/python3.12/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
  File &quot;/build/source/watcherclient/tests/unit/v1/test_strategy_shell.py&quot;, line 22, in &lt;module&gt;
    from watcherclient import shell
  File &quot;/build/source/watcherclient/shell.py&quot;, line 30, in &lt;module&gt;
    from osc_lib import utils
ImportError: cannot import name &#x27;utils&#x27; from &#x27;osc_lib&#x27; (/nix/store/7q41wslnrd187q7q0nvmkqrvmvxk2bj4-python3.12-osc-lib-4.2.0/lib/python3.12/site-packages/osc_lib/__init__.py)

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

python312Packages.python-zunclient
<pre>
=========================
Failures during discovery
=========================
--- import errors ---
Failed to import test module: zunclient.tests.unit.osc.test_plugin
Traceback (most recent call last):
  File &quot;/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/lib/python3.12/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/lib/python3.12/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
  File &quot;/build/source/zunclient/tests/unit/osc/test_plugin.py&quot;, line 16, in &lt;module&gt;
    from zunclient.osc import plugin
  File &quot;/build/source/zunclient/osc/plugin.py&quot;, line 16, in &lt;module&gt;
    from osc_lib import utils
ImportError: cannot import name &#x27;utils&#x27; from &#x27;osc_lib&#x27; (/nix/store/7q41wslnrd187q7q0nvmkqrvmvxk2bj4-python3.12-osc-lib-4.2.0/lib/python3.12/site-packages/osc_lib/__init__.py)

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

python313Packages.osc-placement
<pre>    from osc_placement.resources import allocation
  File &quot;/build/source/osc_placement/resources/allocation.py&quot;, line 13, in &lt;module&gt;
    from osc_lib.command import command
ModuleNotFoundError: No module named &#x27;osc_lib.command&#x27;

Failed to import test module: osc_placement.tests.unit.test_plugin
Traceback (most recent call last):
  File &quot;/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
  File &quot;/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/build/source/osc_placement/tests/unit/test_plugin.py&quot;, line 18, in &lt;module&gt;
    import osc_placement.plugin as plugin
  File &quot;/build/source/osc_placement/plugin.py&quot;, line 17, in &lt;module&gt;
    from osc_lib import utils
ImportError: cannot import name &#x27;utils&#x27; from &#x27;osc_lib&#x27; (/nix/store/5shpcdgp8zsr9qbbylkzh90hg7xygck8-python3.13-osc-lib-4.2.0/lib/python3.13/site-packages/osc_lib/__init__.py)

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

python313Packages.python-designateclient
<pre>  File &quot;/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/build/source/designateclient/tests/osc/v2/test_recordsets.py&quot;, line 15, in &lt;module&gt;
    from osc_lib.tests import utils
ModuleNotFoundError: No module named &#x27;osc_lib.tests&#x27;

Failed to import test module: designateclient.tests.osc.v2.test_zone
Traceback (most recent call last):
  File &quot;/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
  File &quot;/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/build/source/designateclient/tests/osc/v2/test_zone.py&quot;, line 15, in &lt;module&gt;
    from osc_lib.tests import utils
ModuleNotFoundError: No module named &#x27;osc_lib.tests&#x27;

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

watcherclient
<pre>    from watcherclient import shell
  File &quot;/build/source/watcherclient/shell.py&quot;, line 30, in &lt;module&gt;
    from osc_lib import utils
ImportError: cannot import name &#x27;utils&#x27; from &#x27;osc_lib&#x27; (/nix/store/5shpcdgp8zsr9qbbylkzh90hg7xygck8-python3.13-osc-lib-4.2.0/lib/python3.13/site-packages/osc_lib/__init__.py)

Failed to import test module: watcherclient.tests.unit.v1.test_strategy_shell
Traceback (most recent call last):
  File &quot;/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
  File &quot;/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/build/source/watcherclient/tests/unit/v1/test_strategy_shell.py&quot;, line 22, in &lt;module&gt;
    from watcherclient import shell
  File &quot;/build/source/watcherclient/shell.py&quot;, line 30, in &lt;module&gt;
    from osc_lib import utils
ImportError: cannot import name &#x27;utils&#x27; from &#x27;osc_lib&#x27; (/nix/store/5shpcdgp8zsr9qbbylkzh90hg7xygck8-python3.13-osc-lib-4.2.0/lib/python3.13/site-packages/osc_lib/__init__.py)

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

zunclient
<pre>
=========================
Failures during discovery
=========================
--- import errors ---
Failed to import test module: zunclient.tests.unit.osc.test_plugin
Traceback (most recent call last):
  File &quot;/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
  File &quot;/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/build/source/zunclient/tests/unit/osc/test_plugin.py&quot;, line 16, in &lt;module&gt;
    from zunclient.osc import plugin
  File &quot;/build/source/zunclient/osc/plugin.py&quot;, line 16, in &lt;module&gt;
    from osc_lib import utils
ImportError: cannot import name &#x27;utils&#x27; from &#x27;osc_lib&#x27; (/nix/store/5shpcdgp8zsr9qbbylkzh90hg7xygck8-python3.13-osc-lib-4.2.0/lib/python3.13/site-packages/osc_lib/__init__.py)

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

---
### `aarch64-linux`

  :x: 50 packages failed to build:

- heatclient (python313Packages.python-heatclient)
- heatclient.dist (python313Packages.python-heatclient.dist)
- ironicclient (python313Packages.python-ironicclient)
- ironicclient.dist (python313Packages.python-ironicclient.dist)
- magnumclient (python313Packages.python-magnumclient)
- magnumclient.dist (python313Packages.python-magnumclient.dist)
- mistralclient (python313Packages.python-mistralclient)
- mistralclient.dist (python313Packages.python-mistralclient.dist)
- openstackclient (python313Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python313Packages.python-openstackclient.dist)
- python312Packages.osc-placement
- python312Packages.osc-placement.dist
- python312Packages.python-designateclient
- python312Packages.python-designateclient.dist
- python312Packages.python-heatclient
- python312Packages.python-heatclient.dist
- python312Packages.python-ironicclient
- python312Packages.python-ironicclient.dist
- python312Packages.python-magnumclient
- python312Packages.python-magnumclient.dist
- python312Packages.python-mistralclient
- python312Packages.python-mistralclient.dist
- python312Packages.python-neutronclient
- python312Packages.python-neutronclient.dist
- python312Packages.python-octaviaclient
- python312Packages.python-octaviaclient.dist
- python312Packages.python-openstackclient
- python312Packages.python-openstackclient.dist
- python312Packages.python-troveclient
- python312Packages.python-troveclient.dist
- python312Packages.python-watcherclient
- python312Packages.python-watcherclient.dist
- python312Packages.python-zunclient
- python312Packages.python-zunclient.dist
- python313Packages.osc-placement
- python313Packages.osc-placement.dist
- python313Packages.python-designateclient
- python313Packages.python-designateclient.dist
- python313Packages.python-neutronclient
- python313Packages.python-neutronclient.dist
- python313Packages.python-octaviaclient
- python313Packages.python-octaviaclient.dist
- troveclient (python313Packages.python-troveclient)
- troveclient.dist (python313Packages.python-troveclient.dist)
- watcherclient (python313Packages.python-watcherclient)
- watcherclient.dist (python313Packages.python-watcherclient.dist)
- zunclient (python313Packages.python-zunclient)
- zunclient.dist (python313Packages.python-zunclient.dist)

  :white_check_mark: 16 packages built:

- manilaclient (python313Packages.python-manilaclient)
- manilaclient.dist (python313Packages.python-manilaclient.dist)
- python312Packages.osc-lib
- python312Packages.osc-lib.dist
- python312Packages.python-aodhclient
- python312Packages.python-aodhclient.dist
- python312Packages.python-manilaclient
- python312Packages.python-manilaclient.dist
- python312Packages.python-zaqarclient
- python312Packages.python-zaqarclient.dist
- python313Packages.osc-lib
- python313Packages.osc-lib.dist
- python313Packages.python-aodhclient
- python313Packages.python-aodhclient.dist
- python313Packages.python-zaqarclient
- python313Packages.python-zaqarclient.dist

---

Error logs: `aarch64-linux`

ironicclient
<pre>  File &quot;/nix/store/bv3hgziq4mv07whsa3df1d5zh72lxrbk-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/build/source/ironicclient/tests/unit/osc/v1/test_baremetal_volume_connector.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.tests import utils as osctestutils
ModuleNotFoundError: No module named &#x27;osc_lib.tests&#x27;

Failed to import test module: ironicclient.tests.unit.osc.v1.test_baremetal_volume_target
Traceback (most recent call last):
  File &quot;/nix/store/bv3hgziq4mv07whsa3df1d5zh72lxrbk-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
  File &quot;/nix/store/bv3hgziq4mv07whsa3df1d5zh72lxrbk-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/build/source/ironicclient/tests/unit/osc/v1/test_baremetal_volume_target.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.tests import utils as osctestutils
ModuleNotFoundError: No module named &#x27;osc_lib.tests&#x27;

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

mistralclient
<pre>    from mistralclient.commands.v2 import workbooks as workbook_cmd
  File &quot;/build/source/mistralclient/commands/v2/workbooks.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.command import command
ModuleNotFoundError: No module named &#x27;osc_lib.command&#x27;

Failed to import test module: mistralclient.tests.unit.v2.test_cli_workflows
Traceback (most recent call last):
  File &quot;/nix/store/bv3hgziq4mv07whsa3df1d5zh72lxrbk-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
  File &quot;/nix/store/bv3hgziq4mv07whsa3df1d5zh72lxrbk-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/build/source/mistralclient/tests/unit/v2/test_cli_workflows.py&quot;, line 20, in &lt;module&gt;
    from mistralclient.commands.v2 import base as cmd_base
  File &quot;/build/source/mistralclient/commands/v2/base.py&quot;, line 21, in &lt;module&gt;
    from osc_lib.command import command
ModuleNotFoundError: No module named &#x27;osc_lib.command&#x27;

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

openstackclient
<pre>  File &quot;/nix/store/bv3hgziq4mv07whsa3df1d5zh72lxrbk-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/build/python_openstackclient-8.2.0/openstackclient/tests/unit/volume/v3/test_volume_transfer_request.py&quot;, line 19, in &lt;module&gt;
    from osc_lib import utils
ImportError: cannot import name &#x27;utils&#x27; from &#x27;osc_lib&#x27; (/nix/store/pd4ymfb67zkk9dvzc1nr84p09j73c8c7-python3.13-osc-lib-4.2.0/lib/python3.13/site-packages/osc_lib/__init__.py)

Failed to import test module: openstackclient.tests.unit.volume.v3.test_volume_type
Traceback (most recent call last):
  File &quot;/nix/store/bv3hgziq4mv07whsa3df1d5zh72lxrbk-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
  File &quot;/nix/store/bv3hgziq4mv07whsa3df1d5zh72lxrbk-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/build/python_openstackclient-8.2.0/openstackclient/tests/unit/volume/v3/test_volume_type.py&quot;, line 17, in &lt;module&gt;
    from osc_lib.cli import format_columns
ModuleNotFoundError: No module named &#x27;osc_lib.cli&#x27;

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

python312Packages.osc-placement
<pre>    from osc_placement.resources import allocation
  File &quot;/build/source/osc_placement/resources/allocation.py&quot;, line 13, in &lt;module&gt;
    from osc_lib.command import command
ModuleNotFoundError: No module named &#x27;osc_lib.command&#x27;

Failed to import test module: osc_placement.tests.unit.test_plugin
Traceback (most recent call last):
  File &quot;/nix/store/hz4bs0j928y9f2fpdgy86ms050sn43k7-python3-3.12.11/lib/python3.12/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/hz4bs0j928y9f2fpdgy86ms050sn43k7-python3-3.12.11/lib/python3.12/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
  File &quot;/build/source/osc_placement/tests/unit/test_plugin.py&quot;, line 18, in &lt;module&gt;
    import osc_placement.plugin as plugin
  File &quot;/build/source/osc_placement/plugin.py&quot;, line 17, in &lt;module&gt;
    from osc_lib import utils
ImportError: cannot import name &#x27;utils&#x27; from &#x27;osc_lib&#x27; (/nix/store/fp04kxm6j27kp3xcldvh5p27pnwjp0qf-python3.12-osc-lib-4.2.0/lib/python3.12/site-packages/osc_lib/__init__.py)

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

python312Packages.python-designateclient
<pre>             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/hz4bs0j928y9f2fpdgy86ms050sn43k7-python3-3.12.11/lib/python3.12/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
  File &quot;/build/source/designateclient/tests/osc/v2/test_recordsets.py&quot;, line 15, in &lt;module&gt;
    from osc_lib.tests import utils
ModuleNotFoundError: No module named &#x27;osc_lib.tests&#x27;

Failed to import test module: designateclient.tests.osc.v2.test_zone
Traceback (most recent call last):
  File &quot;/nix/store/hz4bs0j928y9f2fpdgy86ms050sn43k7-python3-3.12.11/lib/python3.12/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/hz4bs0j928y9f2fpdgy86ms050sn43k7-python3-3.12.11/lib/python3.12/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
  File &quot;/build/source/designateclient/tests/osc/v2/test_zone.py&quot;, line 15, in &lt;module&gt;
    from osc_lib.tests import utils
ModuleNotFoundError: No module named &#x27;osc_lib.tests&#x27;

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

python312Packages.python-ironicclient
<pre>             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/hz4bs0j928y9f2fpdgy86ms050sn43k7-python3-3.12.11/lib/python3.12/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
  File &quot;/build/source/ironicclient/tests/unit/osc/v1/test_baremetal_volume_connector.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.tests import utils as osctestutils
ModuleNotFoundError: No module named &#x27;osc_lib.tests&#x27;

Failed to import test module: ironicclient.tests.unit.osc.v1.test_baremetal_volume_target
Traceback (most recent call last):
  File &quot;/nix/store/hz4bs0j928y9f2fpdgy86ms050sn43k7-python3-3.12.11/lib/python3.12/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/hz4bs0j928y9f2fpdgy86ms050sn43k7-python3-3.12.11/lib/python3.12/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
  File &quot;/build/source/ironicclient/tests/unit/osc/v1/test_baremetal_volume_target.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.tests import utils as osctestutils
ModuleNotFoundError: No module named &#x27;osc_lib.tests&#x27;

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

python312Packages.python-mistralclient
<pre>    from mistralclient.commands.v2 import workbooks as workbook_cmd
  File &quot;/build/source/mistralclient/commands/v2/workbooks.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.command import command
ModuleNotFoundError: No module named &#x27;osc_lib.command&#x27;

Failed to import test module: mistralclient.tests.unit.v2.test_cli_workflows
Traceback (most recent call last):
  File &quot;/nix/store/hz4bs0j928y9f2fpdgy86ms050sn43k7-python3-3.12.11/lib/python3.12/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/hz4bs0j928y9f2fpdgy86ms050sn43k7-python3-3.12.11/lib/python3.12/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
  File &quot;/build/source/mistralclient/tests/unit/v2/test_cli_workflows.py&quot;, line 20, in &lt;module&gt;
    from mistralclient.commands.v2 import base as cmd_base
  File &quot;/build/source/mistralclient/commands/v2/base.py&quot;, line 21, in &lt;module&gt;
    from osc_lib.command import command
ModuleNotFoundError: No module named &#x27;osc_lib.command&#x27;

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

python312Packages.python-openstackclient
<pre>             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/hz4bs0j928y9f2fpdgy86ms050sn43k7-python3-3.12.11/lib/python3.12/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
  File &quot;/build/python_openstackclient-8.2.0/openstackclient/tests/unit/volume/v3/test_volume_transfer_request.py&quot;, line 19, in &lt;module&gt;
    from osc_lib import utils
ImportError: cannot import name &#x27;utils&#x27; from &#x27;osc_lib&#x27; (/nix/store/fp04kxm6j27kp3xcldvh5p27pnwjp0qf-python3.12-osc-lib-4.2.0/lib/python3.12/site-packages/osc_lib/__init__.py)

Failed to import test module: openstackclient.tests.unit.volume.v3.test_volume_type
Traceback (most recent call last):
  File &quot;/nix/store/hz4bs0j928y9f2fpdgy86ms050sn43k7-python3-3.12.11/lib/python3.12/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/hz4bs0j928y9f2fpdgy86ms050sn43k7-python3-3.12.11/lib/python3.12/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
  File &quot;/build/python_openstackclient-8.2.0/openstackclient/tests/unit/volume/v3/test_volume_type.py&quot;, line 17, in &lt;module&gt;
    from osc_lib.cli import format_columns
ModuleNotFoundError: No module named &#x27;osc_lib.cli&#x27;

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

python312Packages.python-watcherclient
<pre>    from watcherclient import shell
  File &quot;/build/source/watcherclient/shell.py&quot;, line 30, in &lt;module&gt;
    from osc_lib import utils
ImportError: cannot import name &#x27;utils&#x27; from &#x27;osc_lib&#x27; (/nix/store/fp04kxm6j27kp3xcldvh5p27pnwjp0qf-python3.12-osc-lib-4.2.0/lib/python3.12/site-packages/osc_lib/__init__.py)

Failed to import test module: watcherclient.tests.unit.v1.test_strategy_shell
Traceback (most recent call last):
  File &quot;/nix/store/hz4bs0j928y9f2fpdgy86ms050sn43k7-python3-3.12.11/lib/python3.12/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/hz4bs0j928y9f2fpdgy86ms050sn43k7-python3-3.12.11/lib/python3.12/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
  File &quot;/build/source/watcherclient/tests/unit/v1/test_strategy_shell.py&quot;, line 22, in &lt;module&gt;
    from watcherclient import shell
  File &quot;/build/source/watcherclient/shell.py&quot;, line 30, in &lt;module&gt;
    from osc_lib import utils
ImportError: cannot import name &#x27;utils&#x27; from &#x27;osc_lib&#x27; (/nix/store/fp04kxm6j27kp3xcldvh5p27pnwjp0qf-python3.12-osc-lib-4.2.0/lib/python3.12/site-packages/osc_lib/__init__.py)

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

python312Packages.python-zunclient
<pre>
=========================
Failures during discovery
=========================
--- import errors ---
Failed to import test module: zunclient.tests.unit.osc.test_plugin
Traceback (most recent call last):
  File &quot;/nix/store/hz4bs0j928y9f2fpdgy86ms050sn43k7-python3-3.12.11/lib/python3.12/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/hz4bs0j928y9f2fpdgy86ms050sn43k7-python3-3.12.11/lib/python3.12/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
  File &quot;/build/source/zunclient/tests/unit/osc/test_plugin.py&quot;, line 16, in &lt;module&gt;
    from zunclient.osc import plugin
  File &quot;/build/source/zunclient/osc/plugin.py&quot;, line 16, in &lt;module&gt;
    from osc_lib import utils
ImportError: cannot import name &#x27;utils&#x27; from &#x27;osc_lib&#x27; (/nix/store/fp04kxm6j27kp3xcldvh5p27pnwjp0qf-python3.12-osc-lib-4.2.0/lib/python3.12/site-packages/osc_lib/__init__.py)

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

python313Packages.osc-placement
<pre>    from osc_placement.resources import allocation
  File &quot;/build/source/osc_placement/resources/allocation.py&quot;, line 13, in &lt;module&gt;
    from osc_lib.command import command
ModuleNotFoundError: No module named &#x27;osc_lib.command&#x27;

Failed to import test module: osc_placement.tests.unit.test_plugin
Traceback (most recent call last):
  File &quot;/nix/store/bv3hgziq4mv07whsa3df1d5zh72lxrbk-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
  File &quot;/nix/store/bv3hgziq4mv07whsa3df1d5zh72lxrbk-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/build/source/osc_placement/tests/unit/test_plugin.py&quot;, line 18, in &lt;module&gt;
    import osc_placement.plugin as plugin
  File &quot;/build/source/osc_placement/plugin.py&quot;, line 17, in &lt;module&gt;
    from osc_lib import utils
ImportError: cannot import name &#x27;utils&#x27; from &#x27;osc_lib&#x27; (/nix/store/pd4ymfb67zkk9dvzc1nr84p09j73c8c7-python3.13-osc-lib-4.2.0/lib/python3.13/site-packages/osc_lib/__init__.py)

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

python313Packages.python-designateclient
<pre>  File &quot;/nix/store/bv3hgziq4mv07whsa3df1d5zh72lxrbk-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/build/source/designateclient/tests/osc/v2/test_recordsets.py&quot;, line 15, in &lt;module&gt;
    from osc_lib.tests import utils
ModuleNotFoundError: No module named &#x27;osc_lib.tests&#x27;

Failed to import test module: designateclient.tests.osc.v2.test_zone
Traceback (most recent call last):
  File &quot;/nix/store/bv3hgziq4mv07whsa3df1d5zh72lxrbk-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
  File &quot;/nix/store/bv3hgziq4mv07whsa3df1d5zh72lxrbk-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/build/source/designateclient/tests/osc/v2/test_zone.py&quot;, line 15, in &lt;module&gt;
    from osc_lib.tests import utils
ModuleNotFoundError: No module named &#x27;osc_lib.tests&#x27;

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

watcherclient
<pre>    from watcherclient import shell
  File &quot;/build/source/watcherclient/shell.py&quot;, line 30, in &lt;module&gt;
    from osc_lib import utils
ImportError: cannot import name &#x27;utils&#x27; from &#x27;osc_lib&#x27; (/nix/store/pd4ymfb67zkk9dvzc1nr84p09j73c8c7-python3.13-osc-lib-4.2.0/lib/python3.13/site-packages/osc_lib/__init__.py)

Failed to import test module: watcherclient.tests.unit.v1.test_strategy_shell
Traceback (most recent call last):
  File &quot;/nix/store/bv3hgziq4mv07whsa3df1d5zh72lxrbk-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
  File &quot;/nix/store/bv3hgziq4mv07whsa3df1d5zh72lxrbk-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/build/source/watcherclient/tests/unit/v1/test_strategy_shell.py&quot;, line 22, in &lt;module&gt;
    from watcherclient import shell
  File &quot;/build/source/watcherclient/shell.py&quot;, line 30, in &lt;module&gt;
    from osc_lib import utils
ImportError: cannot import name &#x27;utils&#x27; from &#x27;osc_lib&#x27; (/nix/store/pd4ymfb67zkk9dvzc1nr84p09j73c8c7-python3.13-osc-lib-4.2.0/lib/python3.13/site-packages/osc_lib/__init__.py)

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

zunclient
<pre>
=========================
Failures during discovery
=========================
--- import errors ---
Failed to import test module: zunclient.tests.unit.osc.test_plugin
Traceback (most recent call last):
  File &quot;/nix/store/bv3hgziq4mv07whsa3df1d5zh72lxrbk-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
  File &quot;/nix/store/bv3hgziq4mv07whsa3df1d5zh72lxrbk-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/build/source/zunclient/tests/unit/osc/test_plugin.py&quot;, line 16, in &lt;module&gt;
    from zunclient.osc import plugin
  File &quot;/build/source/zunclient/osc/plugin.py&quot;, line 16, in &lt;module&gt;
    from osc_lib import utils
ImportError: cannot import name &#x27;utils&#x27; from &#x27;osc_lib&#x27; (/nix/store/pd4ymfb67zkk9dvzc1nr84p09j73c8c7-python3.13-osc-lib-4.2.0/lib/python3.13/site-packages/osc_lib/__init__.py)

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 58 packages failed to build:

- heatclient (python313Packages.python-heatclient)
- heatclient.dist (python313Packages.python-heatclient.dist)
- ironicclient (python313Packages.python-ironicclient)
- ironicclient.dist (python313Packages.python-ironicclient.dist)
- magnumclient (python313Packages.python-magnumclient)
- magnumclient.dist (python313Packages.python-magnumclient.dist)
- mistralclient (python313Packages.python-mistralclient)
- mistralclient.dist (python313Packages.python-mistralclient.dist)
- openstackclient (python313Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python313Packages.python-openstackclient.dist)
- python312Packages.osc-lib
- python312Packages.osc-lib.dist
- python312Packages.osc-placement
- python312Packages.osc-placement.dist
- python312Packages.python-aodhclient
- python312Packages.python-aodhclient.dist
- python312Packages.python-designateclient
- python312Packages.python-designateclient.dist
- python312Packages.python-heatclient
- python312Packages.python-heatclient.dist
- python312Packages.python-ironicclient
- python312Packages.python-ironicclient.dist
- python312Packages.python-magnumclient
- python312Packages.python-magnumclient.dist
- python312Packages.python-manilaclient
- python312Packages.python-manilaclient.dist
- python312Packages.python-mistralclient
- python312Packages.python-mistralclient.dist
- python312Packages.python-neutronclient
- python312Packages.python-neutronclient.dist
- python312Packages.python-octaviaclient
- python312Packages.python-octaviaclient.dist
- python312Packages.python-openstackclient
- python312Packages.python-openstackclient.dist
- python312Packages.python-troveclient
- python312Packages.python-troveclient.dist
- python312Packages.python-watcherclient
- python312Packages.python-watcherclient.dist
- python312Packages.python-zaqarclient
- python312Packages.python-zaqarclient.dist
- python312Packages.python-zunclient
- python312Packages.python-zunclient.dist
- python313Packages.osc-placement
- python313Packages.osc-placement.dist
- python313Packages.python-designateclient
- python313Packages.python-designateclient.dist
- python313Packages.python-neutronclient
- python313Packages.python-neutronclient.dist
- python313Packages.python-octaviaclient
- python313Packages.python-octaviaclient.dist
- troveclient (python313Packages.python-troveclient)
- troveclient.dist (python313Packages.python-troveclient.dist)
- watcherclient (python313Packages.python-watcherclient)
- watcherclient.dist (python313Packages.python-watcherclient.dist)
- zunclient (python313Packages.python-zunclient)
- zunclient.dist (python313Packages.python-zunclient.dist)

  :white_check_mark: 8 packages built:

- manilaclient (python313Packages.python-manilaclient)
- manilaclient.dist (python313Packages.python-manilaclient.dist)
- python313Packages.osc-lib
- python313Packages.osc-lib.dist
- python313Packages.python-aodhclient
- python313Packages.python-aodhclient.dist
- python313Packages.python-zaqarclient
- python313Packages.python-zaqarclient.dist

---

Error logs: `x86_64-darwin`

ironicclient
<pre>  File &quot;/nix/store/gkspnzkgarw4qvbl4670p3jcbgg6psrg-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/nix/build/nix-build-python3.13-python-ironicclient-5.12.0.drv-10189-557281891/source/ironicclient/tests/unit/osc/v1/test_baremetal_volume_connector.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.tests import utils as osctestutils
ModuleNotFoundError: No module named &#x27;osc_lib.tests&#x27;

Failed to import test module: ironicclient.tests.unit.osc.v1.test_baremetal_volume_target
Traceback (most recent call last):
  File &quot;/nix/store/gkspnzkgarw4qvbl4670p3jcbgg6psrg-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
  File &quot;/nix/store/gkspnzkgarw4qvbl4670p3jcbgg6psrg-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/nix/build/nix-build-python3.13-python-ironicclient-5.12.0.drv-10189-557281891/source/ironicclient/tests/unit/osc/v1/test_baremetal_volume_target.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.tests import utils as osctestutils
ModuleNotFoundError: No module named &#x27;osc_lib.tests&#x27;

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

mistralclient
<pre>    from mistralclient.commands.v2 import workbooks as workbook_cmd
  File &quot;/nix/build/nix-build-python3.13-python-mistralclient-5.4.0.drv-10189-557281893/source/mistralclient/commands/v2/workbooks.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.command import command
ModuleNotFoundError: No module named &#x27;osc_lib.command&#x27;

Failed to import test module: mistralclient.tests.unit.v2.test_cli_workflows
Traceback (most recent call last):
  File &quot;/nix/store/gkspnzkgarw4qvbl4670p3jcbgg6psrg-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
  File &quot;/nix/store/gkspnzkgarw4qvbl4670p3jcbgg6psrg-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/nix/build/nix-build-python3.13-python-mistralclient-5.4.0.drv-10189-557281893/source/mistralclient/tests/unit/v2/test_cli_workflows.py&quot;, line 20, in &lt;module&gt;
    from mistralclient.commands.v2 import base as cmd_base
  File &quot;/nix/build/nix-build-python3.13-python-mistralclient-5.4.0.drv-10189-557281893/source/mistralclient/commands/v2/base.py&quot;, line 21, in &lt;module&gt;
    from osc_lib.command import command
ModuleNotFoundError: No module named &#x27;osc_lib.command&#x27;

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

openstackclient
<pre>  File &quot;/nix/store/gkspnzkgarw4qvbl4670p3jcbgg6psrg-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/nix/build/nix-build-python3.13-python-openstackclient-8.2.0.drv-10189-557281894/python_openstackclient-8.2.0/openstackclient/tests/unit/volume/v3/test_volume_transfer_request.py&quot;, line 19, in &lt;module&gt;
    from osc_lib import utils
ImportError: cannot import name &#x27;utils&#x27; from &#x27;osc_lib&#x27; (/nix/store/dyfpzl079i9f2n3fa3n7jil45njhdbl1-python3.13-osc-lib-4.2.0/lib/python3.13/site-packages/osc_lib/__init__.py)

Failed to import test module: openstackclient.tests.unit.volume.v3.test_volume_type
Traceback (most recent call last):
  File &quot;/nix/store/gkspnzkgarw4qvbl4670p3jcbgg6psrg-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
  File &quot;/nix/store/gkspnzkgarw4qvbl4670p3jcbgg6psrg-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/nix/build/nix-build-python3.13-python-openstackclient-8.2.0.drv-10189-557281894/python_openstackclient-8.2.0/openstackclient/tests/unit/volume/v3/test_volume_type.py&quot;, line 17, in &lt;module&gt;
    from osc_lib.cli import format_columns
ModuleNotFoundError: No module named &#x27;osc_lib.cli&#x27;

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

python312Packages.osc-lib
<pre>

======
Totals
======
Ran: 227 tests in 1.0604 sec.
 - Passed: 222
 - Skipped: 1
 - Expected Fail: 0
 - Unexpected Success: 0
 - Failed: 4
Sum of execute time for each test: 1.7758 sec.

==============
Worker Balance
==============
 - Worker 0 (57 tests) =&gt; 0:00:01.060413
 - Worker 1 (114 tests) =&gt; 0:00:00.276500
 - Worker 2 (56 tests) =&gt; 0:00:00.562732</pre>

python313Packages.osc-placement
<pre>    from osc_placement.resources import allocation
  File &quot;/nix/build/nix-build-python3.13-osc-placement-4.6.0.drv-10189-557281888/source/osc_placement/resources/allocation.py&quot;, line 13, in &lt;module&gt;
    from osc_lib.command import command
ModuleNotFoundError: No module named &#x27;osc_lib.command&#x27;

Failed to import test module: osc_placement.tests.unit.test_plugin
Traceback (most recent call last):
  File &quot;/nix/store/gkspnzkgarw4qvbl4670p3jcbgg6psrg-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
  File &quot;/nix/store/gkspnzkgarw4qvbl4670p3jcbgg6psrg-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/nix/build/nix-build-python3.13-osc-placement-4.6.0.drv-10189-557281888/source/osc_placement/tests/unit/test_plugin.py&quot;, line 18, in &lt;module&gt;
    import osc_placement.plugin as plugin
  File &quot;/nix/build/nix-build-python3.13-osc-placement-4.6.0.drv-10189-557281888/source/osc_placement/plugin.py&quot;, line 17, in &lt;module&gt;
    from osc_lib import utils
ImportError: cannot import name &#x27;utils&#x27; from &#x27;osc_lib&#x27; (/nix/store/dyfpzl079i9f2n3fa3n7jil45njhdbl1-python3.13-osc-lib-4.2.0/lib/python3.13/site-packages/osc_lib/__init__.py)

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

python313Packages.python-designateclient
<pre>  File &quot;/nix/store/gkspnzkgarw4qvbl4670p3jcbgg6psrg-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/nix/build/nix-build-python3.13-python-designateclient-6.3.0.drv-10189-557281890/source/designateclient/tests/osc/v2/test_recordsets.py&quot;, line 15, in &lt;module&gt;
    from osc_lib.tests import utils
ModuleNotFoundError: No module named &#x27;osc_lib.tests&#x27;

Failed to import test module: designateclient.tests.osc.v2.test_zone
Traceback (most recent call last):
  File &quot;/nix/store/gkspnzkgarw4qvbl4670p3jcbgg6psrg-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
  File &quot;/nix/store/gkspnzkgarw4qvbl4670p3jcbgg6psrg-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/nix/build/nix-build-python3.13-python-designateclient-6.3.0.drv-10189-557281890/source/designateclient/tests/osc/v2/test_zone.py&quot;, line 15, in &lt;module&gt;
    from osc_lib.tests import utils
ModuleNotFoundError: No module named &#x27;osc_lib.tests&#x27;

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

watcherclient
<pre>    from watcherclient import shell
  File &quot;/nix/build/nix-build-python3.13-python-watcherclient-4.8.0.drv-10189-557281895/source/watcherclient/shell.py&quot;, line 30, in &lt;module&gt;
    from osc_lib import utils
ImportError: cannot import name &#x27;utils&#x27; from &#x27;osc_lib&#x27; (/nix/store/dyfpzl079i9f2n3fa3n7jil45njhdbl1-python3.13-osc-lib-4.2.0/lib/python3.13/site-packages/osc_lib/__init__.py)

Failed to import test module: watcherclient.tests.unit.v1.test_strategy_shell
Traceback (most recent call last):
  File &quot;/nix/store/gkspnzkgarw4qvbl4670p3jcbgg6psrg-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
  File &quot;/nix/store/gkspnzkgarw4qvbl4670p3jcbgg6psrg-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/nix/build/nix-build-python3.13-python-watcherclient-4.8.0.drv-10189-557281895/source/watcherclient/tests/unit/v1/test_strategy_shell.py&quot;, line 22, in &lt;module&gt;
    from watcherclient import shell
  File &quot;/nix/build/nix-build-python3.13-python-watcherclient-4.8.0.drv-10189-557281895/source/watcherclient/shell.py&quot;, line 30, in &lt;module&gt;
    from osc_lib import utils
ImportError: cannot import name &#x27;utils&#x27; from &#x27;osc_lib&#x27; (/nix/store/dyfpzl079i9f2n3fa3n7jil45njhdbl1-python3.13-osc-lib-4.2.0/lib/python3.13/site-packages/osc_lib/__init__.py)

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

zunclient
<pre>
=========================
Failures during discovery
=========================
--- import errors ---
Failed to import test module: zunclient.tests.unit.osc.test_plugin
Traceback (most recent call last):
  File &quot;/nix/store/gkspnzkgarw4qvbl4670p3jcbgg6psrg-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
  File &quot;/nix/store/gkspnzkgarw4qvbl4670p3jcbgg6psrg-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/nix/build/nix-build-python3.13-python-zunclient-5.2.1.drv-10189-557281897/source/zunclient/tests/unit/osc/test_plugin.py&quot;, line 16, in &lt;module&gt;
    from zunclient.osc import plugin
  File &quot;/nix/build/nix-build-python3.13-python-zunclient-5.2.1.drv-10189-557281897/source/zunclient/osc/plugin.py&quot;, line 16, in &lt;module&gt;
    from osc_lib import utils
ImportError: cannot import name &#x27;utils&#x27; from &#x27;osc_lib&#x27; (/nix/store/dyfpzl079i9f2n3fa3n7jil45njhdbl1-python3.13-osc-lib-4.2.0/lib/python3.13/site-packages/osc_lib/__init__.py)

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 58 packages failed to build:

- heatclient (python313Packages.python-heatclient)
- heatclient.dist (python313Packages.python-heatclient.dist)
- ironicclient (python313Packages.python-ironicclient)
- ironicclient.dist (python313Packages.python-ironicclient.dist)
- magnumclient (python313Packages.python-magnumclient)
- magnumclient.dist (python313Packages.python-magnumclient.dist)
- mistralclient (python313Packages.python-mistralclient)
- mistralclient.dist (python313Packages.python-mistralclient.dist)
- openstackclient (python313Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python313Packages.python-openstackclient.dist)
- python312Packages.osc-lib
- python312Packages.osc-lib.dist
- python312Packages.osc-placement
- python312Packages.osc-placement.dist
- python312Packages.python-aodhclient
- python312Packages.python-aodhclient.dist
- python312Packages.python-designateclient
- python312Packages.python-designateclient.dist
- python312Packages.python-heatclient
- python312Packages.python-heatclient.dist
- python312Packages.python-ironicclient
- python312Packages.python-ironicclient.dist
- python312Packages.python-magnumclient
- python312Packages.python-magnumclient.dist
- python312Packages.python-manilaclient
- python312Packages.python-manilaclient.dist
- python312Packages.python-mistralclient
- python312Packages.python-mistralclient.dist
- python312Packages.python-neutronclient
- python312Packages.python-neutronclient.dist
- python312Packages.python-octaviaclient
- python312Packages.python-octaviaclient.dist
- python312Packages.python-openstackclient
- python312Packages.python-openstackclient.dist
- python312Packages.python-troveclient
- python312Packages.python-troveclient.dist
- python312Packages.python-watcherclient
- python312Packages.python-watcherclient.dist
- python312Packages.python-zaqarclient
- python312Packages.python-zaqarclient.dist
- python312Packages.python-zunclient
- python312Packages.python-zunclient.dist
- python313Packages.osc-placement
- python313Packages.osc-placement.dist
- python313Packages.python-designateclient
- python313Packages.python-designateclient.dist
- python313Packages.python-neutronclient
- python313Packages.python-neutronclient.dist
- python313Packages.python-octaviaclient
- python313Packages.python-octaviaclient.dist
- troveclient (python313Packages.python-troveclient)
- troveclient.dist (python313Packages.python-troveclient.dist)
- watcherclient (python313Packages.python-watcherclient)
- watcherclient.dist (python313Packages.python-watcherclient.dist)
- zunclient (python313Packages.python-zunclient)
- zunclient.dist (python313Packages.python-zunclient.dist)

  :white_check_mark: 8 packages built:

- manilaclient (python313Packages.python-manilaclient)
- manilaclient.dist (python313Packages.python-manilaclient.dist)
- python313Packages.osc-lib
- python313Packages.osc-lib.dist
- python313Packages.python-aodhclient
- python313Packages.python-aodhclient.dist
- python313Packages.python-zaqarclient
- python313Packages.python-zaqarclient.dist

---

Error logs: `aarch64-darwin`

ironicclient
<pre>  File &quot;/nix/store/9px7zzsfnlmj61yy2fpl6z14w93j05is-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/nix/build/nix-build-python3.13-python-ironicclient-5.12.0.drv-8029-4262248274/source/ironicclient/tests/unit/osc/v1/test_baremetal_volume_connector.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.tests import utils as osctestutils
ModuleNotFoundError: No module named &#x27;osc_lib.tests&#x27;

Failed to import test module: ironicclient.tests.unit.osc.v1.test_baremetal_volume_target
Traceback (most recent call last):
  File &quot;/nix/store/9px7zzsfnlmj61yy2fpl6z14w93j05is-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
  File &quot;/nix/store/9px7zzsfnlmj61yy2fpl6z14w93j05is-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/nix/build/nix-build-python3.13-python-ironicclient-5.12.0.drv-8029-4262248274/source/ironicclient/tests/unit/osc/v1/test_baremetal_volume_target.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.tests import utils as osctestutils
ModuleNotFoundError: No module named &#x27;osc_lib.tests&#x27;

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

mistralclient
<pre>    from mistralclient.commands.v2 import workbooks as workbook_cmd
  File &quot;/nix/build/nix-build-python3.13-python-mistralclient-5.4.0.drv-8029-4262248276/source/mistralclient/commands/v2/workbooks.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.command import command
ModuleNotFoundError: No module named &#x27;osc_lib.command&#x27;

Failed to import test module: mistralclient.tests.unit.v2.test_cli_workflows
Traceback (most recent call last):
  File &quot;/nix/store/9px7zzsfnlmj61yy2fpl6z14w93j05is-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
  File &quot;/nix/store/9px7zzsfnlmj61yy2fpl6z14w93j05is-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/nix/build/nix-build-python3.13-python-mistralclient-5.4.0.drv-8029-4262248276/source/mistralclient/tests/unit/v2/test_cli_workflows.py&quot;, line 20, in &lt;module&gt;
    from mistralclient.commands.v2 import base as cmd_base
  File &quot;/nix/build/nix-build-python3.13-python-mistralclient-5.4.0.drv-8029-4262248276/source/mistralclient/commands/v2/base.py&quot;, line 21, in &lt;module&gt;
    from osc_lib.command import command
ModuleNotFoundError: No module named &#x27;osc_lib.command&#x27;

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

openstackclient
<pre>  File &quot;/nix/store/9px7zzsfnlmj61yy2fpl6z14w93j05is-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/nix/build/nix-build-python3.13-python-openstackclient-8.2.0.drv-8029-4262248277/python_openstackclient-8.2.0/openstackclient/tests/unit/volume/v3/test_volume_transfer_request.py&quot;, line 19, in &lt;module&gt;
    from osc_lib import utils
ImportError: cannot import name &#x27;utils&#x27; from &#x27;osc_lib&#x27; (/nix/store/rlq8v6xcwsg04sav196bzz3apjy4vdix-python3.13-osc-lib-4.2.0/lib/python3.13/site-packages/osc_lib/__init__.py)

Failed to import test module: openstackclient.tests.unit.volume.v3.test_volume_type
Traceback (most recent call last):
  File &quot;/nix/store/9px7zzsfnlmj61yy2fpl6z14w93j05is-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
  File &quot;/nix/store/9px7zzsfnlmj61yy2fpl6z14w93j05is-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/nix/build/nix-build-python3.13-python-openstackclient-8.2.0.drv-8029-4262248277/python_openstackclient-8.2.0/openstackclient/tests/unit/volume/v3/test_volume_type.py&quot;, line 17, in &lt;module&gt;
    from osc_lib.cli import format_columns
ModuleNotFoundError: No module named &#x27;osc_lib.cli&#x27;

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

python312Packages.osc-lib
<pre>

======
Totals
======
Ran: 227 tests in 0.7860 sec.
 - Passed: 222
 - Skipped: 1
 - Expected Fail: 0
 - Unexpected Success: 0
 - Failed: 4
Sum of execute time for each test: 1.1319 sec.

==============
Worker Balance
==============
 - Worker 0 (57 tests) =&gt; 0:00:00.780745
 - Worker 1 (114 tests) =&gt; 0:00:00.174632
 - Worker 2 (56 tests) =&gt; 0:00:00.291304</pre>

python313Packages.osc-placement
<pre>    from osc_placement.resources import allocation
  File &quot;/nix/build/nix-build-python3.13-osc-placement-4.6.0.drv-8029-4262248271/source/osc_placement/resources/allocation.py&quot;, line 13, in &lt;module&gt;
    from osc_lib.command import command
ModuleNotFoundError: No module named &#x27;osc_lib.command&#x27;

Failed to import test module: osc_placement.tests.unit.test_plugin
Traceback (most recent call last):
  File &quot;/nix/store/9px7zzsfnlmj61yy2fpl6z14w93j05is-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
  File &quot;/nix/store/9px7zzsfnlmj61yy2fpl6z14w93j05is-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/nix/build/nix-build-python3.13-osc-placement-4.6.0.drv-8029-4262248271/source/osc_placement/tests/unit/test_plugin.py&quot;, line 18, in &lt;module&gt;
    import osc_placement.plugin as plugin
  File &quot;/nix/build/nix-build-python3.13-osc-placement-4.6.0.drv-8029-4262248271/source/osc_placement/plugin.py&quot;, line 17, in &lt;module&gt;
    from osc_lib import utils
ImportError: cannot import name &#x27;utils&#x27; from &#x27;osc_lib&#x27; (/nix/store/rlq8v6xcwsg04sav196bzz3apjy4vdix-python3.13-osc-lib-4.2.0/lib/python3.13/site-packages/osc_lib/__init__.py)

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

python313Packages.python-designateclient
<pre>  File &quot;/nix/store/9px7zzsfnlmj61yy2fpl6z14w93j05is-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/nix/build/nix-build-python3.13-python-designateclient-6.3.0.drv-8029-4262248273/source/designateclient/tests/osc/v2/test_recordsets.py&quot;, line 15, in &lt;module&gt;
    from osc_lib.tests import utils
ModuleNotFoundError: No module named &#x27;osc_lib.tests&#x27;

Failed to import test module: designateclient.tests.osc.v2.test_zone
Traceback (most recent call last):
  File &quot;/nix/store/9px7zzsfnlmj61yy2fpl6z14w93j05is-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
  File &quot;/nix/store/9px7zzsfnlmj61yy2fpl6z14w93j05is-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/nix/build/nix-build-python3.13-python-designateclient-6.3.0.drv-8029-4262248273/source/designateclient/tests/osc/v2/test_zone.py&quot;, line 15, in &lt;module&gt;
    from osc_lib.tests import utils
ModuleNotFoundError: No module named &#x27;osc_lib.tests&#x27;

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

watcherclient
<pre>    from watcherclient import shell
  File &quot;/nix/build/nix-build-python3.13-python-watcherclient-4.8.0.drv-8029-4262248278/source/watcherclient/shell.py&quot;, line 30, in &lt;module&gt;
    from osc_lib import utils
ImportError: cannot import name &#x27;utils&#x27; from &#x27;osc_lib&#x27; (/nix/store/rlq8v6xcwsg04sav196bzz3apjy4vdix-python3.13-osc-lib-4.2.0/lib/python3.13/site-packages/osc_lib/__init__.py)

Failed to import test module: watcherclient.tests.unit.v1.test_strategy_shell
Traceback (most recent call last):
  File &quot;/nix/store/9px7zzsfnlmj61yy2fpl6z14w93j05is-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
  File &quot;/nix/store/9px7zzsfnlmj61yy2fpl6z14w93j05is-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/nix/build/nix-build-python3.13-python-watcherclient-4.8.0.drv-8029-4262248278/source/watcherclient/tests/unit/v1/test_strategy_shell.py&quot;, line 22, in &lt;module&gt;
    from watcherclient import shell
  File &quot;/nix/build/nix-build-python3.13-python-watcherclient-4.8.0.drv-8029-4262248278/source/watcherclient/shell.py&quot;, line 30, in &lt;module&gt;
    from osc_lib import utils
ImportError: cannot import name &#x27;utils&#x27; from &#x27;osc_lib&#x27; (/nix/store/rlq8v6xcwsg04sav196bzz3apjy4vdix-python3.13-osc-lib-4.2.0/lib/python3.13/site-packages/osc_lib/__init__.py)

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

zunclient
<pre>
=========================
Failures during discovery
=========================
--- import errors ---
Failed to import test module: zunclient.tests.unit.osc.test_plugin
Traceback (most recent call last):
  File &quot;/nix/store/9px7zzsfnlmj61yy2fpl6z14w93j05is-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
  File &quot;/nix/store/9px7zzsfnlmj61yy2fpl6z14w93j05is-python3-3.13.6/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/nix/build/nix-build-python3.13-python-zunclient-5.2.1.drv-8029-4262248280/source/zunclient/tests/unit/osc/test_plugin.py&quot;, line 16, in &lt;module&gt;
    from zunclient.osc import plugin
  File &quot;/nix/build/nix-build-python3.13-python-zunclient-5.2.1.drv-8029-4262248280/source/zunclient/osc/plugin.py&quot;, line 16, in &lt;module&gt;
    from osc_lib import utils
ImportError: cannot import name &#x27;utils&#x27; from &#x27;osc_lib&#x27; (/nix/store/rlq8v6xcwsg04sav196bzz3apjy4vdix-python3.13-osc-lib-4.2.0/lib/python3.13/site-packages/osc_lib/__init__.py)

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>
