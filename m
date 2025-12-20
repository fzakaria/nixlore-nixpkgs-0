From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.osc-lib: 4.2.0 -> 4.3.0
Date: Sat, 20 Dec 2025 20:10:31 +0000
Message-ID: <472627.c3678080022@nixpkgs.nixlore.dev>
In-Reply-To: <472627@nixpkgs.nixlore.dev>
References: <472627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472627#issuecomment-3678080022
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 472627`
Commit: [`470b689405b4b42ceb6bfbf801d0d1dc7c3ad4d8`](https://github.com/NixOS/nixpkgs/commit/470b689405b4b42ceb6bfbf801d0d1dc7c3ad4d8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/470b689405b4b42ceb6bfbf801d0d1dc7c3ad4d8..pull/472627/head))
Merge: [`3b39c8fc832c2bfc7ea0d56387ea85ea732f883b`](https://github.com/NixOS/nixpkgs/commit/3b39c8fc832c2bfc7ea0d56387ea85ea732f883b)

Logs: https://github.com/anthonyroussel/nixpkgs-review-gha/actions/runs/20398643284

---
### `x86_64-linux`

  :x: 34 packages failed to build:

- heatclient (python313Packages.python-heatclient)
- heatclient.dist (python313Packages.python-heatclient.dist)
- ironicclient (python313Packages.python-ironicclient)
- ironicclient.dist (python313Packages.python-ironicclient.dist)
- magnumclient (python313Packages.python-magnumclient)
- magnumclient.dist (python313Packages.python-magnumclient.dist)
- neutronclient (python313Packages.python-neutronclient)
- neutronclient.dist (python313Packages.python-neutronclient.dist)
- openstackclient (python313Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python313Packages.python-openstackclient.dist)
- python312Packages.python-designateclient
- python312Packages.python-designateclient.dist
- python312Packages.python-heatclient
- python312Packages.python-heatclient.dist
- python312Packages.python-ironicclient
- python312Packages.python-ironicclient.dist
- python312Packages.python-magnumclient
- python312Packages.python-magnumclient.dist
- python312Packages.python-neutronclient
- python312Packages.python-neutronclient.dist
- python312Packages.python-octaviaclient
- python312Packages.python-octaviaclient.dist
- python312Packages.python-openstackclient
- python312Packages.python-openstackclient.dist
- python312Packages.python-troveclient
- python312Packages.python-troveclient.dist
- python313Packages.python-designateclient
- python313Packages.python-designateclient.dist
- python313Packages.python-octaviaclient
- python313Packages.python-octaviaclient.dist
- troveclient (python313Packages.python-troveclient)
- troveclient.dist (python313Packages.python-troveclient.dist)

  :white_check_mark: 32 packages built:

- manilaclient (python313Packages.python-manilaclient)
- manilaclient.dist (python313Packages.python-manilaclient.dist)
- mistralclient (python313Packages.python-mistralclient)
- mistralclient.dist (python313Packages.python-mistralclient.dist)
- python312Packages.osc-lib
- python312Packages.osc-lib.dist
- python312Packages.osc-placement
- python312Packages.osc-placement.dist
- python312Packages.python-aodhclient
- python312Packages.python-aodhclient.dist
- python312Packages.python-manilaclient
- python312Packages.python-manilaclient.dist
- python312Packages.python-mistralclient
- python312Packages.python-mistralclient.dist
- python312Packages.python-watcherclient
- python312Packages.python-watcherclient.dist
- python312Packages.python-zaqarclient
- python312Packages.python-zaqarclient.dist
- python312Packages.python-zunclient
- python312Packages.python-zunclient.dist
- python313Packages.osc-lib
- python313Packages.osc-lib.dist
- python313Packages.osc-placement
- python313Packages.osc-placement.dist
- python313Packages.python-aodhclient
- python313Packages.python-aodhclient.dist
- watcherclient (python313Packages.python-watcherclient)
- watcherclient.dist (python313Packages.python-watcherclient.dist)
- python313Packages.python-zaqarclient
- python313Packages.python-zaqarclient.dist
- zunclient (python313Packages.python-zunclient)
- zunclient.dist (python313Packages.python-zunclient.dist)

---

Error logs: `x86_64-linux`

ironicclient
<pre>    from osc_lib.tests import utils as osctestutils
  File &quot;/nix/store/jai6jxmvppz0g0bhbh2qfaqdr8hj98ib-python3.13-osc-lib-4.3.0/lib/python3.13/site-packages/osc_lib/tests/utils/__init__.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.test.base import ParserException, TestCase, TestCommand
ModuleNotFoundError: No module named &#x27;osc_lib.test&#x27;

Failed to import test module: ironicclient.tests.unit.osc.v1.test_baremetal_volume_target
Traceback (most recent call last):
  File &quot;/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/lib/python3.13/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
  File &quot;/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/build/source/ironicclient/tests/unit/osc/v1/test_baremetal_volume_target.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.tests import utils as osctestutils
  File &quot;/nix/store/jai6jxmvppz0g0bhbh2qfaqdr8hj98ib-python3.13-osc-lib-4.3.0/lib/python3.13/site-packages/osc_lib/tests/utils/__init__.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.test.base import ParserException, TestCase, TestCommand
ModuleNotFoundError: No module named &#x27;osc_lib.test&#x27;

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

openstackclient
<pre>    from osc_lib.tests import utils as osc_lib_utils
  File &quot;/nix/store/jai6jxmvppz0g0bhbh2qfaqdr8hj98ib-python3.13-osc-lib-4.3.0/lib/python3.13/site-packages/osc_lib/tests/utils/__init__.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.test.base import ParserException, TestCase, TestCommand
ModuleNotFoundError: No module named &#x27;osc_lib.test&#x27;

Failed to import test module: openstackclient.tests.unit.test_shell
Traceback (most recent call last):
  File &quot;/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/lib/python3.13/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
  File &quot;/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/build/python_openstackclient-8.2.0/openstackclient/tests/unit/test_shell.py&quot;, line 20, in &lt;module&gt;
    from osc_lib.tests import utils as osc_lib_test_utils
  File &quot;/nix/store/jai6jxmvppz0g0bhbh2qfaqdr8hj98ib-python3.13-osc-lib-4.3.0/lib/python3.13/site-packages/osc_lib/tests/utils/__init__.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.test.base import ParserException, TestCase, TestCommand
ModuleNotFoundError: No module named &#x27;osc_lib.test&#x27;

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

python312Packages.python-designateclient
<pre>    from osc_lib.tests import utils
  File &quot;/nix/store/lvbx8r5xyjfifm6wnxwmm6srvxrk1y0w-python3.12-osc-lib-4.3.0/lib/python3.12/site-packages/osc_lib/tests/utils/__init__.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.test.base import ParserException, TestCase, TestCommand
ModuleNotFoundError: No module named &#x27;osc_lib.test&#x27;

Failed to import test module: designateclient.tests.osc.v2.test_zone
Traceback (most recent call last):
  File &quot;/nix/store/fdibxyh7xcmqrc172y78awzhxs292gq1-python3-3.12.12/lib/python3.12/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/fdibxyh7xcmqrc172y78awzhxs292gq1-python3-3.12.12/lib/python3.12/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
  File &quot;/build/source/designateclient/tests/osc/v2/test_zone.py&quot;, line 15, in &lt;module&gt;
    from osc_lib.tests import utils
  File &quot;/nix/store/lvbx8r5xyjfifm6wnxwmm6srvxrk1y0w-python3.12-osc-lib-4.3.0/lib/python3.12/site-packages/osc_lib/tests/utils/__init__.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.test.base import ParserException, TestCase, TestCommand
ModuleNotFoundError: No module named &#x27;osc_lib.test&#x27;

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

python312Packages.python-ironicclient
<pre>    from osc_lib.tests import utils as osctestutils
  File &quot;/nix/store/lvbx8r5xyjfifm6wnxwmm6srvxrk1y0w-python3.12-osc-lib-4.3.0/lib/python3.12/site-packages/osc_lib/tests/utils/__init__.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.test.base import ParserException, TestCase, TestCommand
ModuleNotFoundError: No module named &#x27;osc_lib.test&#x27;

Failed to import test module: ironicclient.tests.unit.osc.v1.test_baremetal_volume_target
Traceback (most recent call last):
  File &quot;/nix/store/fdibxyh7xcmqrc172y78awzhxs292gq1-python3-3.12.12/lib/python3.12/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/fdibxyh7xcmqrc172y78awzhxs292gq1-python3-3.12.12/lib/python3.12/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
  File &quot;/build/source/ironicclient/tests/unit/osc/v1/test_baremetal_volume_target.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.tests import utils as osctestutils
  File &quot;/nix/store/lvbx8r5xyjfifm6wnxwmm6srvxrk1y0w-python3.12-osc-lib-4.3.0/lib/python3.12/site-packages/osc_lib/tests/utils/__init__.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.test.base import ParserException, TestCase, TestCommand
ModuleNotFoundError: No module named &#x27;osc_lib.test&#x27;

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

python312Packages.python-openstackclient
<pre>    from osc_lib.tests import utils as osc_lib_utils
  File &quot;/nix/store/lvbx8r5xyjfifm6wnxwmm6srvxrk1y0w-python3.12-osc-lib-4.3.0/lib/python3.12/site-packages/osc_lib/tests/utils/__init__.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.test.base import ParserException, TestCase, TestCommand
ModuleNotFoundError: No module named &#x27;osc_lib.test&#x27;

Failed to import test module: openstackclient.tests.unit.test_shell
Traceback (most recent call last):
  File &quot;/nix/store/fdibxyh7xcmqrc172y78awzhxs292gq1-python3-3.12.12/lib/python3.12/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/fdibxyh7xcmqrc172y78awzhxs292gq1-python3-3.12.12/lib/python3.12/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
  File &quot;/build/python_openstackclient-8.2.0/openstackclient/tests/unit/test_shell.py&quot;, line 20, in &lt;module&gt;
    from osc_lib.tests import utils as osc_lib_test_utils
  File &quot;/nix/store/lvbx8r5xyjfifm6wnxwmm6srvxrk1y0w-python3.12-osc-lib-4.3.0/lib/python3.12/site-packages/osc_lib/tests/utils/__init__.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.test.base import ParserException, TestCase, TestCommand
ModuleNotFoundError: No module named &#x27;osc_lib.test&#x27;

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

python313Packages.python-designateclient
<pre>    from osc_lib.tests import utils
  File &quot;/nix/store/jai6jxmvppz0g0bhbh2qfaqdr8hj98ib-python3.13-osc-lib-4.3.0/lib/python3.13/site-packages/osc_lib/tests/utils/__init__.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.test.base import ParserException, TestCase, TestCommand
ModuleNotFoundError: No module named &#x27;osc_lib.test&#x27;

Failed to import test module: designateclient.tests.osc.v2.test_zone
Traceback (most recent call last):
  File &quot;/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/lib/python3.13/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
  File &quot;/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/build/source/designateclient/tests/osc/v2/test_zone.py&quot;, line 15, in &lt;module&gt;
    from osc_lib.tests import utils
  File &quot;/nix/store/jai6jxmvppz0g0bhbh2qfaqdr8hj98ib-python3.13-osc-lib-4.3.0/lib/python3.13/site-packages/osc_lib/tests/utils/__init__.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.test.base import ParserException, TestCase, TestCommand
ModuleNotFoundError: No module named &#x27;osc_lib.test&#x27;

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

---
### `aarch64-linux`

  :x: 34 packages failed to build:

- heatclient (python313Packages.python-heatclient)
- heatclient.dist (python313Packages.python-heatclient.dist)
- ironicclient (python313Packages.python-ironicclient)
- ironicclient.dist (python313Packages.python-ironicclient.dist)
- magnumclient (python313Packages.python-magnumclient)
- magnumclient.dist (python313Packages.python-magnumclient.dist)
- neutronclient (python313Packages.python-neutronclient)
- neutronclient.dist (python313Packages.python-neutronclient.dist)
- openstackclient (python313Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python313Packages.python-openstackclient.dist)
- python312Packages.python-designateclient
- python312Packages.python-designateclient.dist
- python312Packages.python-heatclient
- python312Packages.python-heatclient.dist
- python312Packages.python-ironicclient
- python312Packages.python-ironicclient.dist
- python312Packages.python-magnumclient
- python312Packages.python-magnumclient.dist
- python312Packages.python-neutronclient
- python312Packages.python-neutronclient.dist
- python312Packages.python-octaviaclient
- python312Packages.python-octaviaclient.dist
- python312Packages.python-openstackclient
- python312Packages.python-openstackclient.dist
- python312Packages.python-troveclient
- python312Packages.python-troveclient.dist
- python313Packages.python-designateclient
- python313Packages.python-designateclient.dist
- python313Packages.python-octaviaclient
- python313Packages.python-octaviaclient.dist
- troveclient (python313Packages.python-troveclient)
- troveclient.dist (python313Packages.python-troveclient.dist)

  :white_check_mark: 32 packages built:

- manilaclient (python313Packages.python-manilaclient)
- manilaclient.dist (python313Packages.python-manilaclient.dist)
- mistralclient (python313Packages.python-mistralclient)
- mistralclient.dist (python313Packages.python-mistralclient.dist)
- python312Packages.osc-lib
- python312Packages.osc-lib.dist
- python312Packages.osc-placement
- python312Packages.osc-placement.dist
- python312Packages.python-aodhclient
- python312Packages.python-aodhclient.dist
- python312Packages.python-manilaclient
- python312Packages.python-manilaclient.dist
- python312Packages.python-mistralclient
- python312Packages.python-mistralclient.dist
- python312Packages.python-watcherclient
- python312Packages.python-watcherclient.dist
- python312Packages.python-zaqarclient
- python312Packages.python-zaqarclient.dist
- python312Packages.python-zunclient
- python312Packages.python-zunclient.dist
- python313Packages.osc-lib
- python313Packages.osc-lib.dist
- python313Packages.osc-placement
- python313Packages.osc-placement.dist
- python313Packages.python-aodhclient
- python313Packages.python-aodhclient.dist
- watcherclient (python313Packages.python-watcherclient)
- watcherclient.dist (python313Packages.python-watcherclient.dist)
- python313Packages.python-zaqarclient
- python313Packages.python-zaqarclient.dist
- zunclient (python313Packages.python-zunclient)
- zunclient.dist (python313Packages.python-zunclient.dist)

---

Error logs: `aarch64-linux`

ironicclient
<pre>    from osc_lib.tests import utils as osctestutils
  File &quot;/nix/store/kr9phq5f9f3v6x0zd8s4smpv9rcp26fy-python3.13-osc-lib-4.3.0/lib/python3.13/site-packages/osc_lib/tests/utils/__init__.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.test.base import ParserException, TestCase, TestCommand
ModuleNotFoundError: No module named &#x27;osc_lib.test&#x27;

Failed to import test module: ironicclient.tests.unit.osc.v1.test_baremetal_volume_target
Traceback (most recent call last):
  File &quot;/nix/store/zc0vzc0vp0amc9iqm3cd542bmim6vh09-python3-3.13.9/lib/python3.13/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
  File &quot;/nix/store/zc0vzc0vp0amc9iqm3cd542bmim6vh09-python3-3.13.9/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/build/source/ironicclient/tests/unit/osc/v1/test_baremetal_volume_target.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.tests import utils as osctestutils
  File &quot;/nix/store/kr9phq5f9f3v6x0zd8s4smpv9rcp26fy-python3.13-osc-lib-4.3.0/lib/python3.13/site-packages/osc_lib/tests/utils/__init__.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.test.base import ParserException, TestCase, TestCommand
ModuleNotFoundError: No module named &#x27;osc_lib.test&#x27;

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

openstackclient
<pre>    from osc_lib.tests import utils as osc_lib_utils
  File &quot;/nix/store/kr9phq5f9f3v6x0zd8s4smpv9rcp26fy-python3.13-osc-lib-4.3.0/lib/python3.13/site-packages/osc_lib/tests/utils/__init__.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.test.base import ParserException, TestCase, TestCommand
ModuleNotFoundError: No module named &#x27;osc_lib.test&#x27;

Failed to import test module: openstackclient.tests.unit.test_shell
Traceback (most recent call last):
  File &quot;/nix/store/zc0vzc0vp0amc9iqm3cd542bmim6vh09-python3-3.13.9/lib/python3.13/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
  File &quot;/nix/store/zc0vzc0vp0amc9iqm3cd542bmim6vh09-python3-3.13.9/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/build/python_openstackclient-8.2.0/openstackclient/tests/unit/test_shell.py&quot;, line 20, in &lt;module&gt;
    from osc_lib.tests import utils as osc_lib_test_utils
  File &quot;/nix/store/kr9phq5f9f3v6x0zd8s4smpv9rcp26fy-python3.13-osc-lib-4.3.0/lib/python3.13/site-packages/osc_lib/tests/utils/__init__.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.test.base import ParserException, TestCase, TestCommand
ModuleNotFoundError: No module named &#x27;osc_lib.test&#x27;

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

python312Packages.python-designateclient
<pre>    from osc_lib.tests import utils
  File &quot;/nix/store/jxzip4fr8gw88gykv916akm5xprvs2s9-python3.12-osc-lib-4.3.0/lib/python3.12/site-packages/osc_lib/tests/utils/__init__.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.test.base import ParserException, TestCase, TestCommand
ModuleNotFoundError: No module named &#x27;osc_lib.test&#x27;

Failed to import test module: designateclient.tests.osc.v2.test_zone
Traceback (most recent call last):
  File &quot;/nix/store/yyns9w3mfdxn5jwqa3lbp461wq9nl5p7-python3-3.12.12/lib/python3.12/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/yyns9w3mfdxn5jwqa3lbp461wq9nl5p7-python3-3.12.12/lib/python3.12/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
  File &quot;/build/source/designateclient/tests/osc/v2/test_zone.py&quot;, line 15, in &lt;module&gt;
    from osc_lib.tests import utils
  File &quot;/nix/store/jxzip4fr8gw88gykv916akm5xprvs2s9-python3.12-osc-lib-4.3.0/lib/python3.12/site-packages/osc_lib/tests/utils/__init__.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.test.base import ParserException, TestCase, TestCommand
ModuleNotFoundError: No module named &#x27;osc_lib.test&#x27;

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

python312Packages.python-ironicclient
<pre>    from osc_lib.tests import utils as osctestutils
  File &quot;/nix/store/jxzip4fr8gw88gykv916akm5xprvs2s9-python3.12-osc-lib-4.3.0/lib/python3.12/site-packages/osc_lib/tests/utils/__init__.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.test.base import ParserException, TestCase, TestCommand
ModuleNotFoundError: No module named &#x27;osc_lib.test&#x27;

Failed to import test module: ironicclient.tests.unit.osc.v1.test_baremetal_volume_target
Traceback (most recent call last):
  File &quot;/nix/store/yyns9w3mfdxn5jwqa3lbp461wq9nl5p7-python3-3.12.12/lib/python3.12/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/yyns9w3mfdxn5jwqa3lbp461wq9nl5p7-python3-3.12.12/lib/python3.12/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
  File &quot;/build/source/ironicclient/tests/unit/osc/v1/test_baremetal_volume_target.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.tests import utils as osctestutils
  File &quot;/nix/store/jxzip4fr8gw88gykv916akm5xprvs2s9-python3.12-osc-lib-4.3.0/lib/python3.12/site-packages/osc_lib/tests/utils/__init__.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.test.base import ParserException, TestCase, TestCommand
ModuleNotFoundError: No module named &#x27;osc_lib.test&#x27;

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

python312Packages.python-openstackclient
<pre>    from osc_lib.tests import utils as osc_lib_utils
  File &quot;/nix/store/jxzip4fr8gw88gykv916akm5xprvs2s9-python3.12-osc-lib-4.3.0/lib/python3.12/site-packages/osc_lib/tests/utils/__init__.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.test.base import ParserException, TestCase, TestCommand
ModuleNotFoundError: No module named &#x27;osc_lib.test&#x27;

Failed to import test module: openstackclient.tests.unit.test_shell
Traceback (most recent call last):
  File &quot;/nix/store/yyns9w3mfdxn5jwqa3lbp461wq9nl5p7-python3-3.12.12/lib/python3.12/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/yyns9w3mfdxn5jwqa3lbp461wq9nl5p7-python3-3.12.12/lib/python3.12/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
  File &quot;/build/python_openstackclient-8.2.0/openstackclient/tests/unit/test_shell.py&quot;, line 20, in &lt;module&gt;
    from osc_lib.tests import utils as osc_lib_test_utils
  File &quot;/nix/store/jxzip4fr8gw88gykv916akm5xprvs2s9-python3.12-osc-lib-4.3.0/lib/python3.12/site-packages/osc_lib/tests/utils/__init__.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.test.base import ParserException, TestCase, TestCommand
ModuleNotFoundError: No module named &#x27;osc_lib.test&#x27;

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

python313Packages.python-designateclient
<pre>    from osc_lib.tests import utils
  File &quot;/nix/store/kr9phq5f9f3v6x0zd8s4smpv9rcp26fy-python3.13-osc-lib-4.3.0/lib/python3.13/site-packages/osc_lib/tests/utils/__init__.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.test.base import ParserException, TestCase, TestCommand
ModuleNotFoundError: No module named &#x27;osc_lib.test&#x27;

Failed to import test module: designateclient.tests.osc.v2.test_zone
Traceback (most recent call last):
  File &quot;/nix/store/zc0vzc0vp0amc9iqm3cd542bmim6vh09-python3-3.13.9/lib/python3.13/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
  File &quot;/nix/store/zc0vzc0vp0amc9iqm3cd542bmim6vh09-python3-3.13.9/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/build/source/designateclient/tests/osc/v2/test_zone.py&quot;, line 15, in &lt;module&gt;
    from osc_lib.tests import utils
  File &quot;/nix/store/kr9phq5f9f3v6x0zd8s4smpv9rcp26fy-python3.13-osc-lib-4.3.0/lib/python3.13/site-packages/osc_lib/tests/utils/__init__.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.test.base import ParserException, TestCase, TestCommand
ModuleNotFoundError: No module named &#x27;osc_lib.test&#x27;

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 34 packages failed to build:

- heatclient (python313Packages.python-heatclient)
- heatclient.dist (python313Packages.python-heatclient.dist)
- ironicclient (python313Packages.python-ironicclient)
- ironicclient.dist (python313Packages.python-ironicclient.dist)
- magnumclient (python313Packages.python-magnumclient)
- magnumclient.dist (python313Packages.python-magnumclient.dist)
- neutronclient (python313Packages.python-neutronclient)
- neutronclient.dist (python313Packages.python-neutronclient.dist)
- openstackclient (python313Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python313Packages.python-openstackclient.dist)
- python312Packages.python-designateclient
- python312Packages.python-designateclient.dist
- python312Packages.python-heatclient
- python312Packages.python-heatclient.dist
- python312Packages.python-ironicclient
- python312Packages.python-ironicclient.dist
- python312Packages.python-magnumclient
- python312Packages.python-magnumclient.dist
- python312Packages.python-neutronclient
- python312Packages.python-neutronclient.dist
- python312Packages.python-octaviaclient
- python312Packages.python-octaviaclient.dist
- python312Packages.python-openstackclient
- python312Packages.python-openstackclient.dist
- python312Packages.python-troveclient
- python312Packages.python-troveclient.dist
- python313Packages.python-designateclient
- python313Packages.python-designateclient.dist
- python313Packages.python-octaviaclient
- python313Packages.python-octaviaclient.dist
- troveclient (python313Packages.python-troveclient)
- troveclient.dist (python313Packages.python-troveclient.dist)

  :white_check_mark: 32 packages built:

- manilaclient (python313Packages.python-manilaclient)
- manilaclient.dist (python313Packages.python-manilaclient.dist)
- mistralclient (python313Packages.python-mistralclient)
- mistralclient.dist (python313Packages.python-mistralclient.dist)
- python312Packages.osc-lib
- python312Packages.osc-lib.dist
- python312Packages.osc-placement
- python312Packages.osc-placement.dist
- python312Packages.python-aodhclient
- python312Packages.python-aodhclient.dist
- python312Packages.python-manilaclient
- python312Packages.python-manilaclient.dist
- python312Packages.python-mistralclient
- python312Packages.python-mistralclient.dist
- python312Packages.python-watcherclient
- python312Packages.python-watcherclient.dist
- python312Packages.python-zaqarclient
- python312Packages.python-zaqarclient.dist
- python312Packages.python-zunclient
- python312Packages.python-zunclient.dist
- python313Packages.osc-lib
- python313Packages.osc-lib.dist
- python313Packages.osc-placement
- python313Packages.osc-placement.dist
- python313Packages.python-aodhclient
- python313Packages.python-aodhclient.dist
- watcherclient (python313Packages.python-watcherclient)
- watcherclient.dist (python313Packages.python-watcherclient.dist)
- python313Packages.python-zaqarclient
- python313Packages.python-zaqarclient.dist
- zunclient (python313Packages.python-zunclient)
- zunclient.dist (python313Packages.python-zunclient.dist)

---

Error logs: `x86_64-darwin`

ironicclient
<pre>    from osc_lib.tests import utils as osctestutils
  File &quot;/nix/store/lg4np0wvimcv7v1z2x7dmn75wybgpaqk-python3.13-osc-lib-4.3.0/lib/python3.13/site-packages/osc_lib/tests/utils/__init__.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.test.base import ParserException, TestCase, TestCommand
ModuleNotFoundError: No module named &#x27;osc_lib.test&#x27;

Failed to import test module: ironicclient.tests.unit.osc.v1.test_baremetal_volume_target
Traceback (most recent call last):
  File &quot;/nix/store/84s01mzl74vh69aphpl3rf07pp49pkz0-python3-3.13.9/lib/python3.13/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
  File &quot;/nix/store/84s01mzl74vh69aphpl3rf07pp49pkz0-python3-3.13.9/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/nix/build/nix-25398-1499518260/source/ironicclient/tests/unit/osc/v1/test_baremetal_volume_target.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.tests import utils as osctestutils
  File &quot;/nix/store/lg4np0wvimcv7v1z2x7dmn75wybgpaqk-python3.13-osc-lib-4.3.0/lib/python3.13/site-packages/osc_lib/tests/utils/__init__.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.test.base import ParserException, TestCase, TestCommand
ModuleNotFoundError: No module named &#x27;osc_lib.test&#x27;

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

openstackclient
<pre>    from osc_lib.tests import utils as osc_lib_utils
  File &quot;/nix/store/lg4np0wvimcv7v1z2x7dmn75wybgpaqk-python3.13-osc-lib-4.3.0/lib/python3.13/site-packages/osc_lib/tests/utils/__init__.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.test.base import ParserException, TestCase, TestCommand
ModuleNotFoundError: No module named &#x27;osc_lib.test&#x27;

Failed to import test module: openstackclient.tests.unit.test_shell
Traceback (most recent call last):
  File &quot;/nix/store/84s01mzl74vh69aphpl3rf07pp49pkz0-python3-3.13.9/lib/python3.13/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
  File &quot;/nix/store/84s01mzl74vh69aphpl3rf07pp49pkz0-python3-3.13.9/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/nix/build/nix-25398-1499518263/python_openstackclient-8.2.0/openstackclient/tests/unit/test_shell.py&quot;, line 20, in &lt;module&gt;
    from osc_lib.tests import utils as osc_lib_test_utils
  File &quot;/nix/store/lg4np0wvimcv7v1z2x7dmn75wybgpaqk-python3.13-osc-lib-4.3.0/lib/python3.13/site-packages/osc_lib/tests/utils/__init__.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.test.base import ParserException, TestCase, TestCommand
ModuleNotFoundError: No module named &#x27;osc_lib.test&#x27;

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

python312Packages.python-designateclient
<pre>    from osc_lib.tests import utils
  File &quot;/nix/store/wwidbclhhvkybj77591mj4p5grrawysr-python3.12-osc-lib-4.3.0/lib/python3.12/site-packages/osc_lib/tests/utils/__init__.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.test.base import ParserException, TestCase, TestCommand
ModuleNotFoundError: No module named &#x27;osc_lib.test&#x27;

Failed to import test module: designateclient.tests.osc.v2.test_zone
Traceback (most recent call last):
  File &quot;/nix/store/978h7w9sbz3f6qi6ra4pp6prqflgqyqq-python3-3.12.12/lib/python3.12/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/978h7w9sbz3f6qi6ra4pp6prqflgqyqq-python3-3.12.12/lib/python3.12/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
  File &quot;/nix/build/nix-25398-1499518291/source/designateclient/tests/osc/v2/test_zone.py&quot;, line 15, in &lt;module&gt;
    from osc_lib.tests import utils
  File &quot;/nix/store/wwidbclhhvkybj77591mj4p5grrawysr-python3.12-osc-lib-4.3.0/lib/python3.12/site-packages/osc_lib/tests/utils/__init__.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.test.base import ParserException, TestCase, TestCommand
ModuleNotFoundError: No module named &#x27;osc_lib.test&#x27;

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

python312Packages.python-ironicclient
<pre>    from osc_lib.tests import utils as osctestutils
  File &quot;/nix/store/wwidbclhhvkybj77591mj4p5grrawysr-python3.12-osc-lib-4.3.0/lib/python3.12/site-packages/osc_lib/tests/utils/__init__.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.test.base import ParserException, TestCase, TestCommand
ModuleNotFoundError: No module named &#x27;osc_lib.test&#x27;

Failed to import test module: ironicclient.tests.unit.osc.v1.test_baremetal_volume_target
Traceback (most recent call last):
  File &quot;/nix/store/978h7w9sbz3f6qi6ra4pp6prqflgqyqq-python3-3.12.12/lib/python3.12/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/978h7w9sbz3f6qi6ra4pp6prqflgqyqq-python3-3.12.12/lib/python3.12/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
  File &quot;/nix/build/nix-25398-1499518292/source/ironicclient/tests/unit/osc/v1/test_baremetal_volume_target.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.tests import utils as osctestutils
  File &quot;/nix/store/wwidbclhhvkybj77591mj4p5grrawysr-python3.12-osc-lib-4.3.0/lib/python3.12/site-packages/osc_lib/tests/utils/__init__.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.test.base import ParserException, TestCase, TestCommand
ModuleNotFoundError: No module named &#x27;osc_lib.test&#x27;

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

python312Packages.python-openstackclient
<pre>    from osc_lib.tests import utils as osc_lib_utils
  File &quot;/nix/store/wwidbclhhvkybj77591mj4p5grrawysr-python3.12-osc-lib-4.3.0/lib/python3.12/site-packages/osc_lib/tests/utils/__init__.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.test.base import ParserException, TestCase, TestCommand
ModuleNotFoundError: No module named &#x27;osc_lib.test&#x27;

Failed to import test module: openstackclient.tests.unit.test_shell
Traceback (most recent call last):
  File &quot;/nix/store/978h7w9sbz3f6qi6ra4pp6prqflgqyqq-python3-3.12.12/lib/python3.12/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/978h7w9sbz3f6qi6ra4pp6prqflgqyqq-python3-3.12.12/lib/python3.12/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
  File &quot;/nix/build/nix-25398-1499518299/python_openstackclient-8.2.0/openstackclient/tests/unit/test_shell.py&quot;, line 20, in &lt;module&gt;
    from osc_lib.tests import utils as osc_lib_test_utils
  File &quot;/nix/store/wwidbclhhvkybj77591mj4p5grrawysr-python3.12-osc-lib-4.3.0/lib/python3.12/site-packages/osc_lib/tests/utils/__init__.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.test.base import ParserException, TestCase, TestCommand
ModuleNotFoundError: No module named &#x27;osc_lib.test&#x27;

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

python313Packages.python-designateclient
<pre>    from osc_lib.tests import utils
  File &quot;/nix/store/lg4np0wvimcv7v1z2x7dmn75wybgpaqk-python3.13-osc-lib-4.3.0/lib/python3.13/site-packages/osc_lib/tests/utils/__init__.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.test.base import ParserException, TestCase, TestCommand
ModuleNotFoundError: No module named &#x27;osc_lib.test&#x27;

Failed to import test module: designateclient.tests.osc.v2.test_zone
Traceback (most recent call last):
  File &quot;/nix/store/84s01mzl74vh69aphpl3rf07pp49pkz0-python3-3.13.9/lib/python3.13/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
  File &quot;/nix/store/84s01mzl74vh69aphpl3rf07pp49pkz0-python3-3.13.9/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/nix/build/nix-25398-1499518259/source/designateclient/tests/osc/v2/test_zone.py&quot;, line 15, in &lt;module&gt;
    from osc_lib.tests import utils
  File &quot;/nix/store/lg4np0wvimcv7v1z2x7dmn75wybgpaqk-python3.13-osc-lib-4.3.0/lib/python3.13/site-packages/osc_lib/tests/utils/__init__.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.test.base import ParserException, TestCase, TestCommand
ModuleNotFoundError: No module named &#x27;osc_lib.test&#x27;

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 34 packages failed to build:

- heatclient (python313Packages.python-heatclient)
- heatclient.dist (python313Packages.python-heatclient.dist)
- ironicclient (python313Packages.python-ironicclient)
- ironicclient.dist (python313Packages.python-ironicclient.dist)
- magnumclient (python313Packages.python-magnumclient)
- magnumclient.dist (python313Packages.python-magnumclient.dist)
- neutronclient (python313Packages.python-neutronclient)
- neutronclient.dist (python313Packages.python-neutronclient.dist)
- openstackclient (python313Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python313Packages.python-openstackclient.dist)
- python312Packages.python-designateclient
- python312Packages.python-designateclient.dist
- python312Packages.python-heatclient
- python312Packages.python-heatclient.dist
- python312Packages.python-ironicclient
- python312Packages.python-ironicclient.dist
- python312Packages.python-magnumclient
- python312Packages.python-magnumclient.dist
- python312Packages.python-neutronclient
- python312Packages.python-neutronclient.dist
- python312Packages.python-octaviaclient
- python312Packages.python-octaviaclient.dist
- python312Packages.python-openstackclient
- python312Packages.python-openstackclient.dist
- python312Packages.python-troveclient
- python312Packages.python-troveclient.dist
- python313Packages.python-designateclient
- python313Packages.python-designateclient.dist
- python313Packages.python-octaviaclient
- python313Packages.python-octaviaclient.dist
- troveclient (python313Packages.python-troveclient)
- troveclient.dist (python313Packages.python-troveclient.dist)

  :white_check_mark: 32 packages built:

- manilaclient (python313Packages.python-manilaclient)
- manilaclient.dist (python313Packages.python-manilaclient.dist)
- mistralclient (python313Packages.python-mistralclient)
- mistralclient.dist (python313Packages.python-mistralclient.dist)
- python312Packages.osc-lib
- python312Packages.osc-lib.dist
- python312Packages.osc-placement
- python312Packages.osc-placement.dist
- python312Packages.python-aodhclient
- python312Packages.python-aodhclient.dist
- python312Packages.python-manilaclient
- python312Packages.python-manilaclient.dist
- python312Packages.python-mistralclient
- python312Packages.python-mistralclient.dist
- python312Packages.python-watcherclient
- python312Packages.python-watcherclient.dist
- python312Packages.python-zaqarclient
- python312Packages.python-zaqarclient.dist
- python312Packages.python-zunclient
- python312Packages.python-zunclient.dist
- python313Packages.osc-lib
- python313Packages.osc-lib.dist
- python313Packages.osc-placement
- python313Packages.osc-placement.dist
- python313Packages.python-aodhclient
- python313Packages.python-aodhclient.dist
- watcherclient (python313Packages.python-watcherclient)
- watcherclient.dist (python313Packages.python-watcherclient.dist)
- python313Packages.python-zaqarclient
- python313Packages.python-zaqarclient.dist
- zunclient (python313Packages.python-zunclient)
- zunclient.dist (python313Packages.python-zunclient.dist)

---

Error logs: `aarch64-darwin`

ironicclient
<pre>    from osc_lib.tests import utils as osctestutils
  File &quot;/nix/store/1ja8z1jkzhkrvrbapnww668y1gll7dwz-python3.13-osc-lib-4.3.0/lib/python3.13/site-packages/osc_lib/tests/utils/__init__.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.test.base import ParserException, TestCase, TestCommand
ModuleNotFoundError: No module named &#x27;osc_lib.test&#x27;

Failed to import test module: ironicclient.tests.unit.osc.v1.test_baremetal_volume_target
Traceback (most recent call last):
  File &quot;/nix/store/xcjk9ill54kjk8mzgq6yydnx9015lidg-python3-3.13.9/lib/python3.13/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
  File &quot;/nix/store/xcjk9ill54kjk8mzgq6yydnx9015lidg-python3-3.13.9/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/nix/build/nix-6510-2868398791/source/ironicclient/tests/unit/osc/v1/test_baremetal_volume_target.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.tests import utils as osctestutils
  File &quot;/nix/store/1ja8z1jkzhkrvrbapnww668y1gll7dwz-python3.13-osc-lib-4.3.0/lib/python3.13/site-packages/osc_lib/tests/utils/__init__.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.test.base import ParserException, TestCase, TestCommand
ModuleNotFoundError: No module named &#x27;osc_lib.test&#x27;

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

openstackclient
<pre>    from osc_lib.tests import utils as osc_lib_utils
  File &quot;/nix/store/1ja8z1jkzhkrvrbapnww668y1gll7dwz-python3.13-osc-lib-4.3.0/lib/python3.13/site-packages/osc_lib/tests/utils/__init__.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.test.base import ParserException, TestCase, TestCommand
ModuleNotFoundError: No module named &#x27;osc_lib.test&#x27;

Failed to import test module: openstackclient.tests.unit.test_shell
Traceback (most recent call last):
  File &quot;/nix/store/xcjk9ill54kjk8mzgq6yydnx9015lidg-python3-3.13.9/lib/python3.13/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
  File &quot;/nix/store/xcjk9ill54kjk8mzgq6yydnx9015lidg-python3-3.13.9/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/nix/build/nix-6510-2868398794/python_openstackclient-8.2.0/openstackclient/tests/unit/test_shell.py&quot;, line 20, in &lt;module&gt;
    from osc_lib.tests import utils as osc_lib_test_utils
  File &quot;/nix/store/1ja8z1jkzhkrvrbapnww668y1gll7dwz-python3.13-osc-lib-4.3.0/lib/python3.13/site-packages/osc_lib/tests/utils/__init__.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.test.base import ParserException, TestCase, TestCommand
ModuleNotFoundError: No module named &#x27;osc_lib.test&#x27;

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

python312Packages.python-designateclient
<pre>    from osc_lib.tests import utils
  File &quot;/nix/store/v9gly0gxbzgiscxnwb05xdb0l9fpvmk4-python3.12-osc-lib-4.3.0/lib/python3.12/site-packages/osc_lib/tests/utils/__init__.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.test.base import ParserException, TestCase, TestCommand
ModuleNotFoundError: No module named &#x27;osc_lib.test&#x27;

Failed to import test module: designateclient.tests.osc.v2.test_zone
Traceback (most recent call last):
  File &quot;/nix/store/nrk1773m026hlgkk7vlpvc2s6zlwf1rh-python3-3.12.12/lib/python3.12/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/nrk1773m026hlgkk7vlpvc2s6zlwf1rh-python3-3.12.12/lib/python3.12/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
  File &quot;/nix/build/nix-6510-2868398780/source/designateclient/tests/osc/v2/test_zone.py&quot;, line 15, in &lt;module&gt;
    from osc_lib.tests import utils
  File &quot;/nix/store/v9gly0gxbzgiscxnwb05xdb0l9fpvmk4-python3.12-osc-lib-4.3.0/lib/python3.12/site-packages/osc_lib/tests/utils/__init__.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.test.base import ParserException, TestCase, TestCommand
ModuleNotFoundError: No module named &#x27;osc_lib.test&#x27;

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

python312Packages.python-ironicclient
<pre>    from osc_lib.tests import utils as osctestutils
  File &quot;/nix/store/v9gly0gxbzgiscxnwb05xdb0l9fpvmk4-python3.12-osc-lib-4.3.0/lib/python3.12/site-packages/osc_lib/tests/utils/__init__.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.test.base import ParserException, TestCase, TestCommand
ModuleNotFoundError: No module named &#x27;osc_lib.test&#x27;

Failed to import test module: ironicclient.tests.unit.osc.v1.test_baremetal_volume_target
Traceback (most recent call last):
  File &quot;/nix/store/nrk1773m026hlgkk7vlpvc2s6zlwf1rh-python3-3.12.12/lib/python3.12/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/nrk1773m026hlgkk7vlpvc2s6zlwf1rh-python3-3.12.12/lib/python3.12/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
  File &quot;/nix/build/nix-6510-2868398781/source/ironicclient/tests/unit/osc/v1/test_baremetal_volume_target.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.tests import utils as osctestutils
  File &quot;/nix/store/v9gly0gxbzgiscxnwb05xdb0l9fpvmk4-python3.12-osc-lib-4.3.0/lib/python3.12/site-packages/osc_lib/tests/utils/__init__.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.test.base import ParserException, TestCase, TestCommand
ModuleNotFoundError: No module named &#x27;osc_lib.test&#x27;

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

python312Packages.python-openstackclient
<pre>    from osc_lib.tests import utils as osc_lib_utils
  File &quot;/nix/store/v9gly0gxbzgiscxnwb05xdb0l9fpvmk4-python3.12-osc-lib-4.3.0/lib/python3.12/site-packages/osc_lib/tests/utils/__init__.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.test.base import ParserException, TestCase, TestCommand
ModuleNotFoundError: No module named &#x27;osc_lib.test&#x27;

Failed to import test module: openstackclient.tests.unit.test_shell
Traceback (most recent call last):
  File &quot;/nix/store/nrk1773m026hlgkk7vlpvc2s6zlwf1rh-python3-3.12.12/lib/python3.12/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/nrk1773m026hlgkk7vlpvc2s6zlwf1rh-python3-3.12.12/lib/python3.12/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
  File &quot;/nix/build/nix-6510-2868398784/python_openstackclient-8.2.0/openstackclient/tests/unit/test_shell.py&quot;, line 20, in &lt;module&gt;
    from osc_lib.tests import utils as osc_lib_test_utils
  File &quot;/nix/store/v9gly0gxbzgiscxnwb05xdb0l9fpvmk4-python3.12-osc-lib-4.3.0/lib/python3.12/site-packages/osc_lib/tests/utils/__init__.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.test.base import ParserException, TestCase, TestCommand
ModuleNotFoundError: No module named &#x27;osc_lib.test&#x27;

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>

python313Packages.python-designateclient
<pre>    from osc_lib.tests import utils
  File &quot;/nix/store/1ja8z1jkzhkrvrbapnww668y1gll7dwz-python3.13-osc-lib-4.3.0/lib/python3.13/site-packages/osc_lib/tests/utils/__init__.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.test.base import ParserException, TestCase, TestCommand
ModuleNotFoundError: No module named &#x27;osc_lib.test&#x27;

Failed to import test module: designateclient.tests.osc.v2.test_zone
Traceback (most recent call last):
  File &quot;/nix/store/xcjk9ill54kjk8mzgq6yydnx9015lidg-python3-3.13.9/lib/python3.13/unittest/loader.py&quot;, line 396, in _find_test_path
    module = self._get_module_from_name(name)
  File &quot;/nix/store/xcjk9ill54kjk8mzgq6yydnx9015lidg-python3-3.13.9/lib/python3.13/unittest/loader.py&quot;, line 339, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/nix/build/nix-6510-2868398790/source/designateclient/tests/osc/v2/test_zone.py&quot;, line 15, in &lt;module&gt;
    from osc_lib.tests import utils
  File &quot;/nix/store/1ja8z1jkzhkrvrbapnww668y1gll7dwz-python3.13-osc-lib-4.3.0/lib/python3.13/site-packages/osc_lib/tests/utils/__init__.py&quot;, line 18, in &lt;module&gt;
    from osc_lib.test.base import ParserException, TestCase, TestCommand
ModuleNotFoundError: No module named &#x27;osc_lib.test&#x27;

================================================================================
The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.</pre>
