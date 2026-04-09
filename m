From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.rich-click: 1.9.5 -> 1.9.7
Date: Thu, 09 Apr 2026 10:20:16 +0000
Message-ID: <507856.c4213388901@nixpkgs.nixlore.dev>
In-Reply-To: <507856@nixpkgs.nixlore.dev>
References: <507856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507856#issuecomment-4213388901
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 507856`
Commit: `53756dd54ee8845bb7f60c672a96e012620d6a42`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 9 packages failed to build:

- meshtasticd
- python314Packages.netbox-interface-synchronization
- python314Packages.netbox-interface-synchronization.dist
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-plugin-prometheus-sd.dist
- python314Packages.netbox-qrcode
- python314Packages.netbox-qrcode.dist
- robotframework-tidy
- robotframework-tidy.dist

  :white_check_mark: 97 packages built:

- apache-airflow
- apache-airflow.dist
- browsr
- browsr.dist
- bump-my-version (python313Packages.bump-my-version)
- bump-my-version.dist (python313Packages.bump-my-version.dist)
- esphome
- esphome.dist
- esptool
- esptool.dist
- harlequin
- harlequin.dist
- isponsorblocktv
- isponsorblocktv.dist
- leanblueprint (python313Packages.leanblueprint)
- leanblueprint.dist (python313Packages.leanblueprint.dist)
- litestar (python313Packages.litestar)
- litestar.dist (python313Packages.litestar.dist)
- makejinja
- makejinja.dist
- multiqc
- multiqc.dist
- netbox (netbox_4_5)
- platformio (platformio-chrootenv)
- platformio-core
- platformio-core.dist
- platformio-core.udev
- python313Packages.cross-web
- python313Packages.cross-web.dist
- python313Packages.cyclonedds-python
- python313Packages.cyclonedds-python.dist
- python313Packages.lxmf
- python313Packages.lxmf.dist
- python313Packages.netbox-attachments
- python313Packages.netbox-attachments.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-contract
- python313Packages.netbox-contract.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-floorplan-plugin
- python313Packages.netbox-floorplan-plugin.dist
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-interface-synchronization.dist
- python313Packages.netbox-napalm-plugin
- python313Packages.netbox-napalm-plugin.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-qrcode
- python313Packages.netbox-qrcode.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- python313Packages.netbox-topology-views
- python313Packages.netbox-topology-views.dist
- python313Packages.nomadnet
- python313Packages.nomadnet.dist
- python313Packages.rich-click
- python313Packages.rich-click.dist
- rns (python313Packages.rns)
- rns.dist (python313Packages.rns.dist)
- python313Packages.strawberry-django
- python313Packages.strawberry-django.dist
- python313Packages.strawberry-graphql
- python313Packages.strawberry-graphql.dist
- python313Packages.typed-settings
- python313Packages.typed-settings.dist
- python313Packages.weaviate-client
- python313Packages.weaviate-client.dist
- python314Packages.bump-my-version
- python314Packages.bump-my-version.dist
- python314Packages.leanblueprint
- python314Packages.leanblueprint.dist
- python314Packages.litestar
- python314Packages.litestar.dist
- python314Packages.lxmf
- python314Packages.lxmf.dist
- python314Packages.netbox-bgp
- python314Packages.netbox-bgp.dist
- python314Packages.netbox-documents
- python314Packages.netbox-documents.dist
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-reorder-rack.dist
- python314Packages.netbox-routing
- python314Packages.netbox-routing.dist
- python314Packages.nomadnet
- python314Packages.nomadnet.dist
- python314Packages.rich-click
- python314Packages.rich-click.dist
- python314Packages.rns
- python314Packages.rns.dist
- python314Packages.typed-settings
- python314Packages.typed-settings.dist
- python314Packages.weaviate-client
- python314Packages.weaviate-client.dist

---

Error logs: `x86_64-linux`

meshtasticd
<pre>    r = adapter.send(request, **kwargs)
  File &quot;/nix/store/knlk45h5km3r1i6i38izw3cmk6xznpqz-python3.13-requests-2.32.5/lib/python3.13/site-packages/requests/adapters.py&quot;, line 677, in send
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

python314Packages.netbox-interface-synchronization
<pre>  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/94v9dz7r48l9smkxlzzs6lyb19h7xn6v-python3.14-netbox-interface-synchronization-4.1.7/lib/python3.14/site-packages/netbox_interface_synchronization/__init__.py&quot;, line 1, in &lt;module&gt;
    from netbox.plugins import PluginConfig
  File &quot;/nix/store/crb4337yfqfqg1lz1bibrsb4qbqwdj47-netbox-4.5.7/opt/netbox/netbox/netbox/plugins/__init__.py&quot;, line 14, in &lt;module&gt;
    from .navigation import *
  File &quot;/nix/store/crb4337yfqfqg1lz1bibrsb4qbqwdj47-netbox-4.5.7/opt/netbox/netbox/netbox/plugins/navigation.py&quot;, line 5, in &lt;module&gt;
    from netbox.choices import ButtonColorChoices
  File &quot;/nix/store/crb4337yfqfqg1lz1bibrsb4qbqwdj47-netbox-4.5.7/opt/netbox/netbox/netbox/choices.py&quot;, line 3, in &lt;module&gt;
    from utilities.choices import ChoiceSet
  File &quot;/nix/store/crb4337yfqfqg1lz1bibrsb4qbqwdj47-netbox-4.5.7/opt/netbox/netbox/utilities/choices.py&quot;, line 6, in &lt;module&gt;
    from utilities.data import get_config_value_ci
  File &quot;/nix/store/crb4337yfqfqg1lz1bibrsb4qbqwdj47-netbox-4.5.7/opt/netbox/netbox/utilities/data.py&quot;, line 4, in &lt;module&gt;
    from django.db.backends.postgresql.psycopg_any import NumericRange
  File &quot;/nix/store/5ghrw44w2cx1373dix3d33r56nl5g22p-python3.14-django-5.2.12/lib/python3.14/site-packages/django/db/backends/postgresql/psycopg_any.py&quot;, line 77, in &lt;module&gt;
    from psycopg2 import errors, extensions, sql  # NOQA
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ModuleNotFoundError: No module named &#x27;psycopg2&#x27;</pre>

python314Packages.netbox-plugin-prometheus-sd
<pre>  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/5fzvlmnlvid2w6hjqzij50dzf196sp8v-python3.14-netbox-plugin-prometheus-sd-1.3.0/lib/python3.14/site-packages/netbox_prometheus_sd/__init__.py&quot;, line 5, in &lt;module&gt;
    from netbox.plugins import PluginConfig
  File &quot;/nix/store/crb4337yfqfqg1lz1bibrsb4qbqwdj47-netbox-4.5.7/opt/netbox/netbox/netbox/plugins/__init__.py&quot;, line 14, in &lt;module&gt;
    from .navigation import *
  File &quot;/nix/store/crb4337yfqfqg1lz1bibrsb4qbqwdj47-netbox-4.5.7/opt/netbox/netbox/netbox/plugins/navigation.py&quot;, line 5, in &lt;module&gt;
    from netbox.choices import ButtonColorChoices
  File &quot;/nix/store/crb4337yfqfqg1lz1bibrsb4qbqwdj47-netbox-4.5.7/opt/netbox/netbox/netbox/choices.py&quot;, line 3, in &lt;module&gt;
    from utilities.choices import ChoiceSet
  File &quot;/nix/store/crb4337yfqfqg1lz1bibrsb4qbqwdj47-netbox-4.5.7/opt/netbox/netbox/utilities/choices.py&quot;, line 6, in &lt;module&gt;
    from utilities.data import get_config_value_ci
  File &quot;/nix/store/crb4337yfqfqg1lz1bibrsb4qbqwdj47-netbox-4.5.7/opt/netbox/netbox/utilities/data.py&quot;, line 4, in &lt;module&gt;
    from django.db.backends.postgresql.psycopg_any import NumericRange
  File &quot;/nix/store/5ghrw44w2cx1373dix3d33r56nl5g22p-python3.14-django-5.2.12/lib/python3.14/site-packages/django/db/backends/postgresql/psycopg_any.py&quot;, line 77, in &lt;module&gt;
    from psycopg2 import errors, extensions, sql  # NOQA
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ModuleNotFoundError: No module named &#x27;psycopg2&#x27;</pre>

python314Packages.netbox-qrcode
<pre>  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/23fa0qraqxnmp5liidckdd5yas8hb34h-python3.14-netbox-qrcode-0.0.20/lib/python3.14/site-packages/netbox_qrcode/__init__.py&quot;, line 1, in &lt;module&gt;
    from netbox.plugins import PluginConfig
  File &quot;/nix/store/crb4337yfqfqg1lz1bibrsb4qbqwdj47-netbox-4.5.7/opt/netbox/netbox/netbox/plugins/__init__.py&quot;, line 14, in &lt;module&gt;
    from .navigation import *
  File &quot;/nix/store/crb4337yfqfqg1lz1bibrsb4qbqwdj47-netbox-4.5.7/opt/netbox/netbox/netbox/plugins/navigation.py&quot;, line 5, in &lt;module&gt;
    from netbox.choices import ButtonColorChoices
  File &quot;/nix/store/crb4337yfqfqg1lz1bibrsb4qbqwdj47-netbox-4.5.7/opt/netbox/netbox/netbox/choices.py&quot;, line 3, in &lt;module&gt;
    from utilities.choices import ChoiceSet
  File &quot;/nix/store/crb4337yfqfqg1lz1bibrsb4qbqwdj47-netbox-4.5.7/opt/netbox/netbox/utilities/choices.py&quot;, line 6, in &lt;module&gt;
    from utilities.data import get_config_value_ci
  File &quot;/nix/store/crb4337yfqfqg1lz1bibrsb4qbqwdj47-netbox-4.5.7/opt/netbox/netbox/utilities/data.py&quot;, line 4, in &lt;module&gt;
    from django.db.backends.postgresql.psycopg_any import NumericRange
  File &quot;/nix/store/5ghrw44w2cx1373dix3d33r56nl5g22p-python3.14-django-5.2.12/lib/python3.14/site-packages/django/db/backends/postgresql/psycopg_any.py&quot;, line 77, in &lt;module&gt;
    from psycopg2 import errors, extensions, sql  # NOQA
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ModuleNotFoundError: No module named &#x27;psycopg2&#x27;</pre>

robotframework-tidy
<pre>  &lt;string&gt;:137: PendingDeprecationWarning: `use_rich_markup=` will be deprecated in a future version of rich-click. Please use `text_markup=` instead.

tests/atest/transformers/RenameVariables/test_transformer.py::TestRenameVariables::test_try_except
  /nix/store/d7bvmjwchyy0f75ibps1iy1hp7rvdnvm-python3.13-robotframework-7.4.2/lib/python3.13/site-packages/robot/parsing/model/blocks.py:368: UserWarning: &#x27;Try.variable&#x27; is deprecated and will be removed in Robot Framework 8.0. Use &#x27;Try.assign&#x27; instead.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/utest/test_cli.py::TestCli::test_list_transformers[4---list] - AssertionError: robotidy exit code: 2 does not match expected: 0
FAILED tests/utest/test_cli.py::TestCli::test_list_transformers[4--l] - AssertionError: robotidy exit code: 2 does not match expected: 0
FAILED tests/utest/test_cli.py::TestCli::test_list_transformers[5---list] - AssertionError: robotidy exit code: 2 does not match expected: 0
FAILED tests/utest/test_cli.py::TestCli::test_list_transformers[5--l] - AssertionError: robotidy exit code: 2 does not match expected: 0
FAILED tests/utest/test_cli.py::TestCli::test_list_transformers[None---list] - AssertionError: robotidy exit code: 2 does not match expected: 0
FAILED tests/utest/test_cli.py::TestCli::test_list_transformers[None--l] - AssertionError: robotidy exit code: 2 does not match expected: 0
FAILED tests/utest/test_cli.py::TestCli::test_list_no_config - AssertionError: robotidy exit code: 2 does not match expected: 0
FAILED tests/utest/test_cli.py::TestGenerateConfig::test_generate_default_config - AssertionError: robotidy exit code: 2 does not match expected: 0
FAILED tests/utest/test_cli.py::TestGenerateConfig::test_generate_config_ignore_existing_config - AssertionError: robotidy exit code: 2 does not match expected: 0
FAILED tests/utest/test_cli.py::TestGenerateConfig::test_generate_config_with_cli_config - AssertionError: assert False
FAILED tests/utest/test_cli.py::TestGenerateConfig::test_missing_dependency - AssertionError: robotidy exit code: 2 does not match expected: 1
========== 11 failed, 780 passed, 459 skipped, 1254 warnings in 6.56s ==========</pre>
