From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.xlrd: migrate to pyproject
Date: Tue, 16 Jun 2026 14:38:25 +0000
Message-ID: <532303.c4719964074@nixpkgs.nixlore.dev>
In-Reply-To: <532303@nixpkgs.nixlore.dev>
References: <532303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532303#issuecomment-4719964074
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Already broken:
[![](https://hydra-banner.harinn.dev/build/329715203)](https://hydra.nixos.org/build/329715203)
[![](https://hydra-banner.harinn.dev/build/331453581)](https://hydra.nixos.org/build/331453581)
[![](https://hydra-banner.harinn.dev/build/331455974)](https://hydra.nixos.org/build/331455974)

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 532303`
Commit: `16ca6be93319ef526f9b48c0bbbe29e66bd8f5a9`

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- adscan
- credsweeper (python313Packages.credsweeper)
- python314Packages.credsweeper

  :white_check_mark: 96 packages built:

- aider-chat-full
- aider-chat-with-help
- alpaca
- convertx
- csvkit
- glitchtip
- inventree
- markitdown-mcp
- netbox
- netboxPlugins.netbox-attachments (python313Packages.netbox-attachments)
- netboxPlugins.netbox-bgp (python313Packages.netbox-bgp)
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-contract (python313Packages.netbox-contract)
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-documents (python313Packages.netbox-documents)
- netboxPlugins.netbox-floorplan-plugin (python313Packages.netbox-floorplan-plugin)
- netboxPlugins.netbox-interface-synchronization (python313Packages.netbox-interface-synchronization)
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-napalm-plugin (python313Packages.netbox-napalm-plugin)
- netboxPlugins.netbox-plugin-prometheus-sd (python313Packages.netbox-plugin-prometheus-sd)
- netboxPlugins.netbox-qrcode (python313Packages.netbox-qrcode)
- netboxPlugins.netbox-reorder-rack (python313Packages.netbox-reorder-rack)
- netboxPlugins.netbox-routing (python313Packages.netbox-routing)
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-topology-views (python313Packages.netbox-topology-views)
- odoo18
- open-webui
- peering-manager
- phonemizer (python313Packages.phonemizer)
- pretalx
- py-wacz (python313Packages.wacz)
- python313Packages.agate-excel
- python313Packages.canmatrix
- python313Packages.csvw
- python313Packages.daft
- python313Packages.django-import-export
- python313Packages.django-tables2
- python313Packages.frictionless
- python313Packages.glueviz
- python313Packages.kokoro
- python313Packages.langchain-huggingface
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llm-sentence-transformers
- python313Packages.manifest-ml
- python313Packages.markitdown
- python313Packages.misaki
- python313Packages.nemosis
- python313Packages.pandera
- python313Packages.pyexcel-ods
- python313Packages.pyexcel-xls
- python313Packages.pylint-django
- python313Packages.python-benedict
- python313Packages.segments
- python313Packages.sentence-transformers
- python313Packages.svgdigitizer
- python313Packages.txtai
- python313Packages.xlrd
- python314Packages.agate-excel
- python314Packages.canmatrix
- python314Packages.csvw
- python314Packages.django-import-export
- python314Packages.django-tables2
- python314Packages.frictionless
- python314Packages.glueviz
- python314Packages.langchain-huggingface
- python314Packages.llm-sentence-transformers
- python314Packages.manifest-ml
- python314Packages.markitdown
- python314Packages.misaki
- python314Packages.nemosis
- python314Packages.netbox-bgp
- python314Packages.netbox-documents
- python314Packages.netbox-interface-synchronization
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-qrcode
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-routing
- python314Packages.pandera
- python314Packages.phonemizer
- python314Packages.pyexcel-ods
- python314Packages.pyexcel-xls
- python314Packages.pylint-django
- python314Packages.python-benedict
- python314Packages.segments
- python314Packages.sentence-transformers
- python314Packages.svgdigitizer
- python314Packages.txtai
- python314Packages.wacz
- python314Packages.xlrd
- strictdoc
- tandoor-recipes
- visidata

---

credsweeper
<pre>-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_app.py::TestApp::test_external_ml_n - AssertionError: 0 != 630
FAILED tests/test_app.py::TestApp::test_external_ml_p - AssertionError: 0 != 630
FAILED tests/test_app.py::TestApp::test_import_config_n - AssertionError: 0 != 630
FAILED tests/test_app.py::TestApp::test_import_config_p - AssertionError: &#x27;&#x27; != &#x27;Error in cpuinfo: failed to parse the lis[591 chars]s.\n&#x27;
+ Error in cpuinfo: failed to parse the list of possible processors in /sys/devices/system/cpu/possible
+ Error in cpuinfo: failed to parse the list of present processors in /sys/devices/system/cpu/present
+ Error in cpuinfo: failed to parse both lists of possible and present processors
+ onnxruntime cpuid_info warning: Failed to initialize PyTorch cpuinfo library. May cause CPU EP performance degradation due to undetected CPU features.
+ onnxruntime cpuid_info warning: Unknown CPU vendor. cpuinfo_vendor value: 0
+ onnxruntime warning: cpuinfo_initialize failed. May cause CPU EP performance degradation due to undetected CPU features.
FAILED tests/test_app.py::TestApp::test_it_works_n - AssertionError: &#x27;usage: python -m credsweeper [-h] (--path[880 chars]ired&#x27; != &#x27;Error in cpuinfo: failed to parse the lis[1510 chars]ired&#x27;
- usage: python -m credsweeper [-h] (--path PATH [PATH ...] | --diff_path PATH [PATH ...] | --export_config [PATH] | --export_log_config [PATH] | --git PATH) [--ref REF] [--rules PATH] [--severity SEVERITY] [--config PATH] [--log_config PATH] [--denylist PATH] [--find-by-ext] [--pedantic | --no-pedantic] [--depth POSITIVE_INT] [--no-filters] [--doc] [--ml_threshold THRESHOLD_OR_FLOAT_OR_ZERO] [--ml_batch_size POSITIVE_INT] [--ml_config PATH] [--ml_model PATH] [--ml_providers STR] [--jobs POSITIVE_INT] [--thrifty | --no-thrifty] [--skip_ignored] [--error | --no-error] [--save-json [PATH]] [--save-xlsx [PATH]] [--stdout | --no-stdout] [--color | --no-color] [--hashed | --no-hashed] [--subtext | --no-subtext] [--sort | --no-sort] [--log LOG_LEVEL] [--size_limit SIZE_LIMIT] [--banner] [--version] python -m credsweeper: error: one of the arguments --path --diff_path --export_config --export_log_config --git is required
+ Error in cpuinfo: failed to parse the list of possible processors in /sys/devices/system/cpu/possible Error in cpuinfo: failed to parse the list of present processors in /sys/devices/system/cpu/present Error in cpuinfo: failed to parse both lists of possible and present processors onnxruntime cpuid_info warning: Failed to initialize PyTorch cpuinfo library. May cause CPU EP performance degradation due to undetected CPU features. onnxruntime cpuid_info warning: Unknown CPU vendor. cpuinfo_vendor value: 0 onnxruntime warning: cpuinfo_initialize failed. May cause CPU EP performance degradation due to undetected CPU features. usage: python -m credsweeper [-h] (--path PATH [PATH ...] | --diff_path PATH [PATH ...] | --export_config [PATH] | --export_log_config [PATH] | --git PATH) [--ref REF] [--rules PATH] [--severity SEVERITY] [--config PATH] [--log_config PATH] [--denylist PATH] [--find-by-ext] [--pedantic | --no-pedantic] [--depth POSITIVE_INT] [--no-filters] [--doc] [--ml_threshold THRESHOLD_OR_FLOAT_OR_ZERO] [--ml_batch_size POSITIVE_INT] [--ml_config PATH] [--ml_model PATH] [--ml_providers STR] [--jobs POSITIVE_INT] [--thrifty | --no-thrifty] [--skip_ignored] [--error | --no-error] [--save-json [PATH]] [--save-xlsx [PATH]] [--stdout | --no-stdout] [--color | --no-color] [--hashed | --no-hashed] [--subtext | --no-subtext] [--sort | --no-sort] [--log LOG_LEVEL] [--size_limit SIZE_LIMIT] [--banner] [--version] python -m credsweeper: error: one of the arguments --path --diff_path --export_config --export_log_config --git is required
FAILED tests/test_app.py::TestApp::test_log_n - AssertionError: 0 != 630
FAILED tests/test_app.py::TestApp::test_log_p - AssertionError: 0 != 630
FAILED tests/test_app.py::TestApp::test_no_filters_p - AssertionError: 0 != 630
FAILED tests/test_app.py::TestApp::test_rules_ml_n - AssertionError: 0 != 630
= 9 failed, 1156 passed, 1 skipped, 26 deselected, 41 warnings in 181.36s (0:03:01) =</pre>

python314Packages.credsweeper
<pre>-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_app.py::TestApp::test_external_ml_n - AssertionError: 0 != 630
FAILED tests/test_app.py::TestApp::test_external_ml_p - AssertionError: 0 != 630
FAILED tests/test_app.py::TestApp::test_import_config_n - AssertionError: 0 != 630
FAILED tests/test_app.py::TestApp::test_import_config_p - AssertionError: &#x27;&#x27; != &#x27;Error in cpuinfo: failed to parse the lis[591 chars]s.\n&#x27;
+ Error in cpuinfo: failed to parse the list of possible processors in /sys/devices/system/cpu/possible
+ Error in cpuinfo: failed to parse the list of present processors in /sys/devices/system/cpu/present
+ Error in cpuinfo: failed to parse both lists of possible and present processors
+ onnxruntime cpuid_info warning: Failed to initialize PyTorch cpuinfo library. May cause CPU EP performance degradation due to undetected CPU features.
+ onnxruntime cpuid_info warning: Unknown CPU vendor. cpuinfo_vendor value: 0
+ onnxruntime warning: cpuinfo_initialize failed. May cause CPU EP performance degradation due to undetected CPU features.
FAILED tests/test_app.py::TestApp::test_it_works_n - AssertionError: &#x27;usage: python -m credsweeper [-h] (--path[880 chars]ired&#x27; != &#x27;Error in cpuinfo: failed to parse the lis[1510 chars]ired&#x27;
- usage: python -m credsweeper [-h] (--path PATH [PATH ...] | --diff_path PATH [PATH ...] | --export_config [PATH] | --export_log_config [PATH] | --git PATH) [--ref REF] [--rules PATH] [--severity SEVERITY] [--config PATH] [--log_config PATH] [--denylist PATH] [--find-by-ext] [--pedantic | --no-pedantic] [--depth POSITIVE_INT] [--no-filters] [--doc] [--ml_threshold THRESHOLD_OR_FLOAT_OR_ZERO] [--ml_batch_size POSITIVE_INT] [--ml_config PATH] [--ml_model PATH] [--ml_providers STR] [--jobs POSITIVE_INT] [--thrifty | --no-thrifty] [--skip_ignored] [--error | --no-error] [--save-json [PATH]] [--save-xlsx [PATH]] [--stdout | --no-stdout] [--color | --no-color] [--hashed | --no-hashed] [--subtext | --no-subtext] [--sort | --no-sort] [--log LOG_LEVEL] [--size_limit SIZE_LIMIT] [--banner] [--version] python -m credsweeper: error: one of the arguments --path --diff_path --export_config --export_log_config --git is required
+ Error in cpuinfo: failed to parse the list of possible processors in /sys/devices/system/cpu/possible Error in cpuinfo: failed to parse the list of present processors in /sys/devices/system/cpu/present Error in cpuinfo: failed to parse both lists of possible and present processors onnxruntime cpuid_info warning: Failed to initialize PyTorch cpuinfo library. May cause CPU EP performance degradation due to undetected CPU features. onnxruntime cpuid_info warning: Unknown CPU vendor. cpuinfo_vendor value: 0 onnxruntime warning: cpuinfo_initialize failed. May cause CPU EP performance degradation due to undetected CPU features. usage: python -m credsweeper [-h] (--path PATH [PATH ...] | --diff_path PATH [PATH ...] | --export_config [PATH] | --export_log_config [PATH] | --git PATH) [--ref REF] [--rules PATH] [--severity SEVERITY] [--config PATH] [--log_config PATH] [--denylist PATH] [--find-by-ext] [--pedantic | --no-pedantic] [--depth POSITIVE_INT] [--no-filters] [--doc] [--ml_threshold THRESHOLD_OR_FLOAT_OR_ZERO] [--ml_batch_size POSITIVE_INT] [--ml_config PATH] [--ml_model PATH] [--ml_providers STR] [--jobs POSITIVE_INT] [--thrifty | --no-thrifty] [--skip_ignored] [--error | --no-error] [--save-json [PATH]] [--save-xlsx [PATH]] [--stdout | --no-stdout] [--color | --no-color] [--hashed | --no-hashed] [--subtext | --no-subtext] [--sort | --no-sort] [--log LOG_LEVEL] [--size_limit SIZE_LIMIT] [--banner] [--version] python -m credsweeper: error: one of the arguments --path --diff_path --export_config --export_log_config --git is required
FAILED tests/test_app.py::TestApp::test_log_n - AssertionError: 0 != 630
FAILED tests/test_app.py::TestApp::test_log_p - AssertionError: 0 != 630
FAILED tests/test_app.py::TestApp::test_no_filters_p - AssertionError: 0 != 630
FAILED tests/test_app.py::TestApp::test_rules_ml_n - AssertionError: 0 != 630
= 9 failed, 1156 passed, 1 skipped, 26 deselected, 3 warnings in 193.83s (0:03:13) =</pre>
