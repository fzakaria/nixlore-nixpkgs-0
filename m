From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.runs: modernize
Date: Fri, 25 Sep 2026 03:59:35 +0000
Message-ID: <566706.c5826451525@nixpkgs.nixlore.dev>
In-Reply-To: <566706@nixpkgs.nixlore.dev>
References: <566706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566706#issuecomment-5826451525
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 566706 --tests`
Commit: `9905e0a7945eb2e0f1f10776b3e3ef63faa527a8`

---
### `aarch64-darwin`

  ❌ 56 packages failed to build:

- instawow
- netbox (netbox_4_6)
- netbox.tests.satisfiesBaseRequirements (netbox_4_6.tests.satisfiesBaseRequirements)
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-documents
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-plugin-prometheus-sd
- netboxPlugins.netbox-reorder-rack
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- pacu
- python313Packages.aioboto3
- python313Packages.aiohttp-client-cache
- python313Packages.chalice
- python313Packages.cross-web
- python313Packages.dbt-snowflake
- python313Packages.karton-asciimagic
- python313Packages.karton-autoit-ripper
- python313Packages.karton-classifier
- python313Packages.karton-config-extractor
- python313Packages.karton-core
- python313Packages.karton-dashboard
- python313Packages.karton-mwdb-reporter
- python313Packages.karton-yaramatcher
- python313Packages.snowflake-connector-python
- python313Packages.snowflake-core
- python313Packages.snowflake-sqlalchemy
- python313Packages.strawberry-graphql
- python313Packages.strawberry-graphql-django
- python313Packages.toggl-cli
- python314Packages.aioboto3
- python314Packages.aiohttp-client-cache
- python314Packages.chalice
- python314Packages.cross-web
- python314Packages.inquirer3
- python314Packages.karton-asciimagic
- python314Packages.karton-autoit-ripper
- python314Packages.karton-classifier
- python314Packages.karton-config-extractor
- python314Packages.karton-core
- python314Packages.karton-dashboard
- python314Packages.karton-mwdb-reporter
- python314Packages.karton-yaramatcher
- python314Packages.snowflake-connector-python
- python314Packages.snowflake-core
- python314Packages.snowflake-sqlalchemy
- python314Packages.strawberry-graphql
- python314Packages.strawberry-graphql-django
- python314Packages.toggl-cli
- snowflake-cli

  ✅ 11 packages built:

- mov-cli
- python313Packages.editor
- python313Packages.inquirer
- python313Packages.inquirer3
- python313Packages.runs
- python313Packages.translatepy
- python314Packages.editor
- python314Packages.inquirer
- python314Packages.runs
- python314Packages.translatepy
- translatepy

---

Error logs: `aarch64-darwin`

python313Packages.chalice
<pre>    start_time = datetime.utcnow() - timedelta(minutes=10)

tests/unit/test_logs.py::test_dont_default_if_explicit_since_is_provided
  /nix/var/nix/builds/nix-78560-2923758543/source/tests/unit/test_logs.py:291: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    utcnow = datetime.utcnow()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/functional/cli/test_factory.py::test_can_create_local_server - PermissionError: [Errno 1] Operation not permitted
FAILED tests/unit/test_local.py::test_can_provide_port_to_local_server - PermissionError: [Errno 1] Operation not permitted
FAILED tests/unit/test_local.py::test_can_provide_host_to_local_server - PermissionError: [Errno 1] Operation not permitted
FAILED tests/unit/test_local.py::test_wraps_custom_sample_app_with_local_chalice - PermissionError: [Errno 1] Operation not permitted
FAILED tests/unit/test_local.py::TestLocalDevServer::test_does_use_daemon_threads - PermissionError: [Errno 1] Operation not permitted
ERROR tests/functional/test_local.py::test_has_thread_safe_current_request - PermissionError: [Errno 1] Operation not permitted
ERROR tests/functional/test_local.py::test_can_accept_get_request - PermissionError: [Errno 1] Operation not permitted
ERROR tests/functional/test_local.py::test_can_get_unicode_string_content_length - PermissionError: [Errno 1] Operation not permitted
ERROR tests/functional/test_local.py::test_can_accept_options_request - PermissionError: [Errno 1] Operation not permitted
ERROR tests/functional/test_local.py::test_can_accept_multiple_options_request - PermissionError: [Errno 1] Operation not permitted
ERROR tests/functional/test_local.py::test_can_accept_multiple_connections - PermissionError: [Errno 1] Operation not permitted
= 5 failed, 1370 passed, 16 skipped, 7 deselected, 29 warnings, 6 errors in 44.95s =</pre>

python313Packages.toggl-cli
<pre>    from toggl.api.models import (
    ...&lt;11 lines&gt;...
    )
  File &quot;{{storeDir}}/lib/python3.13/site-packages/toggl/api/models.py&quot;, line 12, in &lt;module&gt;
    from toggl.api import base, fields
  File &quot;{{storeDir}}/lib/python3.13/site-packages/toggl/api/base.py&quot;, line 9, in &lt;module&gt;
    from toggl import utils, exceptions
  File &quot;{{storeDir}}/lib/python3.13/site-packages/toggl/utils/__init__.py&quot;, line 1, in &lt;module&gt;
    from toggl.utils.others import toggl, SubCommandsGroup
  File &quot;{{storeDir}}/lib/python3.13/site-packages/toggl/utils/others.py&quot;, line 9, in &lt;module&gt;
    from toggl.utils.config import Config
  File &quot;{{storeDir}}/lib/python3.13/site-packages/toggl/utils/config.py&quot;, line 50, in &lt;module&gt;
    class IniConfigMixin:
    ...&lt;119 lines&gt;...
                os.chmod(self._config_path, 0o600)
  File &quot;{{storeDir}}/lib/python3.13/site-packages/toggl/utils/config.py&quot;, line 65, in IniConfigMixin
    _old_file_path = Path.expanduser(Path(&#x27;~/.togglrc&#x27;))
  File &quot;{{storeDir}}/lib/python3.13/pathlib/_local.py&quot;, line 808, in expanduser
    raise RuntimeError(&quot;Could not determine home directory.&quot;)
RuntimeError: Could not determine home directory.</pre>

python314Packages.chalice
<pre>    start_time = datetime.utcnow() - timedelta(minutes=10)

tests/unit/test_logs.py::test_dont_default_if_explicit_since_is_provided
  /nix/var/nix/builds/nix-78560-2923758321/source/tests/unit/test_logs.py:291: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    utcnow = datetime.utcnow()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/functional/cli/test_factory.py::test_can_create_local_server - PermissionError: [Errno 1] Operation not permitted
FAILED tests/unit/test_local.py::test_can_provide_port_to_local_server - PermissionError: [Errno 1] Operation not permitted
FAILED tests/unit/test_local.py::test_can_provide_host_to_local_server - PermissionError: [Errno 1] Operation not permitted
FAILED tests/unit/test_local.py::test_wraps_custom_sample_app_with_local_chalice - PermissionError: [Errno 1] Operation not permitted
FAILED tests/unit/test_local.py::TestLocalDevServer::test_does_use_daemon_threads - PermissionError: [Errno 1] Operation not permitted
ERROR tests/functional/test_local.py::test_has_thread_safe_current_request - PermissionError: [Errno 1] Operation not permitted
ERROR tests/functional/test_local.py::test_can_accept_get_request - PermissionError: [Errno 1] Operation not permitted
ERROR tests/functional/test_local.py::test_can_get_unicode_string_content_length - PermissionError: [Errno 1] Operation not permitted
ERROR tests/functional/test_local.py::test_can_accept_options_request - PermissionError: [Errno 1] Operation not permitted
ERROR tests/functional/test_local.py::test_can_accept_multiple_options_request - PermissionError: [Errno 1] Operation not permitted
ERROR tests/functional/test_local.py::test_can_accept_multiple_connections - PermissionError: [Errno 1] Operation not permitted
= 5 failed, 1370 passed, 16 skipped, 7 deselected, 24 warnings, 6 errors in 47.42s =</pre>

python314Packages.inquirer3
<pre>E           child_fd: 13
E           closed: False
E           timeout: 30
E           delimiter: &lt;class &#x27;pexpect.exceptions.EOF&#x27;&gt;
E           logfile: None
E           logfile_read: None
E           logfile_send: None
E           maxread: 2000
E           ignorecase: False
E           searchwindowsize: None
E           delaybeforesend: 0.05
E           delayafterclose: 0.1
E           delayafterterminate: 0.1
E           searcher: searcher_re:
E               0: re.compile(b&#x27;History.*&#x27;)

/nix/store/q1l5gaaxq2bybr418h9zq10j09fpjlyg-python3.14-pexpect-4.9.0/lib/python3.14/site-packages/pexpect/expect.py:144: TIMEOUT
=========================== short test summary info ============================
FAILED tests/acceptance/test_checkbox.py::CheckTest::test_select_with_arrows - pexpect.exceptions.TIMEOUT: Timeout exceeded.
======================== 1 failed, 156 passed in 48.62s ========================</pre>

python314Packages.toggl-cli
<pre>    from toggl.api.models import (
    ...&lt;11 lines&gt;...
    )
  File &quot;{{storeDir}}/lib/python3.14/site-packages/toggl/api/models.py&quot;, line 12, in &lt;module&gt;
    from toggl.api import base, fields
  File &quot;{{storeDir}}/lib/python3.14/site-packages/toggl/api/base.py&quot;, line 9, in &lt;module&gt;
    from toggl import utils, exceptions
  File &quot;{{storeDir}}/lib/python3.14/site-packages/toggl/utils/__init__.py&quot;, line 1, in &lt;module&gt;
    from toggl.utils.others import toggl, SubCommandsGroup
  File &quot;{{storeDir}}/lib/python3.14/site-packages/toggl/utils/others.py&quot;, line 9, in &lt;module&gt;
    from toggl.utils.config import Config
  File &quot;{{storeDir}}/lib/python3.14/site-packages/toggl/utils/config.py&quot;, line 50, in &lt;module&gt;
    class IniConfigMixin:
    ...&lt;119 lines&gt;...
                os.chmod(self._config_path, 0o600)
  File &quot;{{storeDir}}/lib/python3.14/site-packages/toggl/utils/config.py&quot;, line 65, in IniConfigMixin
    _old_file_path = Path.expanduser(Path(&#x27;~/.togglrc&#x27;))
  File &quot;{{storeDir}}/lib/python3.14/pathlib/__init__.py&quot;, line 1249, in expanduser
    raise RuntimeError(&quot;Could not determine home directory.&quot;)
RuntimeError: Could not determine home directory.</pre>
