From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.diskcache: migrate to pyproject
Date: Wed, 09 Sep 2026 06:12:19 +0000
Message-ID: <560862.c5596772235@nixpkgs.nixlore.dev>
In-Reply-To: <560862@nixpkgs.nixlore.dev>
References: <560862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560862#issuecomment-5596772235
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 560862`
Commit: `3106003bfb4adcf4d1ad51e9811d42af58b7296c`

---
### `x86_64-linux`

  :fast_forward: 7 packages marked as broken and skipped:

- mozphab
- python313Packages.dvc-gdrive
- python313Packages.glean-sdk
- python313Packages.reflex-chakra
- python314Packages.dvc-gdrive
- python314Packages.glean-sdk
- python314Packages.reflex-chakra

  :x: 8 packages failed to build:

- datalad-gooey (python314Packages.datalad-gooey)
- echidna
- instawow
- python313Packages.datalad-gooey
- python313Packages.datalad-next
- python313Packages.datashaper
- python314Packages.datalad-next
- python314Packages.datashaper

  :white_check_mark: 212 packages built:

- adscan
- aider-chat
- aider-chat-full
- aider-chat-with-bedrock
- aider-chat-with-browser
- aider-chat-with-help
- aider-chat-with-playwright
- asn1editor
- beanprice
- btcli
- conan
- crewai
- datalad
- datatrove
- deja-dup
- duplicity
- duply
- dvc
- dvc-with-remotes
- executor
- inkscape-extensions.inkstitch
- jenkins-job-builder
- lookup-license
- maestral
- maestral-gui
- magnumclient
- mistralclient
- mozillavpn
- netexec
- neutronclient
- openstackclient-full
- picard
- portmod
- python-matter-server
- python313Packages.aardwolf
- python313Packages.aodhclient
- python313Packages.apache-beam
- python313Packages.asn1tools
- python313Packages.bittensor
- python313Packages.cantools
- python313Packages.clu
- python313Packages.crewai
- python313Packages.datalad
- python313Packages.diskcache
- python313Packages.dm-sonnet
- python313Packages.dvc
- python313Packages.dvc-data
- python313Packages.dvc-hdfs
- python313Packages.dvclive
- python313Packages.eth-account
- python313Packages.eth-keyfile
- python313Packages.eth-keys
- python313Packages.eth-tester
- python313Packages.executor
- python313Packages.experiment-utilities
- python313Packages.fasteners
- python313Packages.glean-parser
- python313Packages.heudiconv
- python313Packages.home-assistant-chip-clusters
- python313Packages.home-assistant-chip-core
- python313Packages.home-assistant-chip-wheels
- python313Packages.instructor
- python313Packages.jenkins-job-builder
- python313Packages.kserve
- python313Packages.lida
- python313Packages.llama-cpp-python
- python313Packages.llm-gguf
- python313Packages.llmx
- python313Packages.lookup-license
- python313Packages.maestral
- python313Packages.manimgl
- python313Packages.matter-python-client
- python313Packages.mlcroissant
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.oslo-concurrency
- python313Packages.osprofiler
- python313Packages.otcextensions
- python313Packages.outlines
- python313Packages.py-evm
- python313Packages.pysigma
- python313Packages.pysigma-backend-crowdstrike
- python313Packages.pysigma-backend-elasticsearch
- python313Packages.pysigma-backend-insightidr
- python313Packages.pysigma-backend-loki
- python313Packages.pysigma-backend-opensearch
- python313Packages.pysigma-backend-qradar
- python313Packages.pysigma-backend-splunk
- python313Packages.pysigma-backend-sqlite
- python313Packages.pysigma-pipeline-sysmon
- python313Packages.pysigma-pipeline-windows
- python313Packages.python-magnumclient
- python313Packages.python-matter-server
- python313Packages.python-mistralclient
- python313Packages.python-neutronclient
- python313Packages.python-novaclient
- python313Packages.python-troveclient
- python313Packages.reflex
- python313Packages.scancode-toolkit
- python313Packages.slither-analyzer
- python313Packages.sqlalchemy-file
- python313Packages.starlette-admin
- python313Packages.tempest
- python313Packages.tensorflow-datasets
- python313Packages.torchrl
- python313Packages.update-dotdee
- python313Packages.vllm
- python313Packages.web3
- python314Packages.aardwolf
- python314Packages.aodhclient
- python314Packages.apache-beam
- python314Packages.asn1tools
- python314Packages.bittensor
- python314Packages.cantools
- python314Packages.crewai
- python314Packages.datalad
- python314Packages.diskcache
- python314Packages.dvc
- python314Packages.dvc-data
- python314Packages.dvc-hdfs
- python314Packages.dvclive
- python314Packages.eth-account
- python314Packages.eth-keyfile
- python314Packages.eth-keys
- python314Packages.eth-tester
- python314Packages.executor
- python314Packages.experiment-utilities
- python314Packages.fasteners
- python314Packages.glean-parser
- python314Packages.heudiconv
- python314Packages.home-assistant-chip-clusters
- python314Packages.home-assistant-chip-core
- python314Packages.home-assistant-chip-wheels
- python314Packages.instructor
- python314Packages.jenkins-job-builder
- python314Packages.lida
- python314Packages.llama-cpp-python
- python314Packages.llm-gguf
- python314Packages.llmx
- python314Packages.lookup-license
- python314Packages.maestral
- python314Packages.manimgl
- python314Packages.matter-python-client
- python314Packages.mlcroissant
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.oslo-concurrency
- python314Packages.osprofiler
- python314Packages.otcextensions
- python314Packages.py-evm
- python314Packages.pysigma
- python314Packages.pysigma-backend-crowdstrike
- python314Packages.pysigma-backend-elasticsearch
- python314Packages.pysigma-backend-insightidr
- python314Packages.pysigma-backend-loki
- python314Packages.pysigma-backend-opensearch
- python314Packages.pysigma-backend-qradar
- python314Packages.pysigma-backend-splunk
- python314Packages.pysigma-backend-sqlite
- python314Packages.pysigma-pipeline-sysmon
- python314Packages.pysigma-pipeline-windows
- python314Packages.python-magnumclient
- python314Packages.python-matter-server
- python314Packages.python-mistralclient
- python314Packages.python-neutronclient
- python314Packages.python-novaclient
- python314Packages.python-troveclient
- python314Packages.reflex
- python314Packages.scancode-toolkit
- python314Packages.slither-analyzer
- python314Packages.sqlalchemy-file
- python314Packages.starlette-admin
- python314Packages.tempest
- python314Packages.update-dotdee
- python314Packages.web3
- rotate-backups
- sbom-compliance-tool
- sigma-cli
- slither-analyzer
- terraform-compliance
- tests.home-assistant-components.alexa
- tests.home-assistant-components.august
- tests.home-assistant-components.automation
- tests.home-assistant-components.cast
- tests.home-assistant-components.cloud
- tests.home-assistant-components.default_config
- tests.home-assistant-components.google_assistant
- tests.home-assistant-components.http
- tests.home-assistant-components.loqed
- tests.home-assistant-components.matter
- tests.home-assistant-components.miele
- tests.home-assistant-components.mobile_app
- tests.home-assistant-components.monzo
- tests.home-assistant-components.netatmo
- tests.home-assistant-components.onedrive
- tests.home-assistant-components.onedrive_for_business
- tests.home-assistant-components.overseerr
- tests.home-assistant-components.owntracks
- tests.home-assistant-components.plaato
- tests.home-assistant-components.rachio
- tests.home-assistant-components.script
- tests.home-assistant-components.switchbot_cloud
- tests.home-assistant-components.toon
- tests.home-assistant-components.watts
- tests.home-assistant-components.withings
- tests.home-assistant-components.yale
- tests.home-assistant-components.yolink
- trezorctl
- troveclient
- update-dotdee
- vimPlugins.aider-nvim
- vllm

---

Error logs: `x86_64-linux`

python313Packages.datalad-next
<pre>pytest flags: -m pytest --ignore-glob=datalad_next/commands/tests/test_download.py --ignore-glob=datalad_next/archive_operations/tests/test_tarfile.py -k not\ \(test_uncurl_addurl_unredirected\)\ and\ not\ \(test_uncurl\)\ and\ not\ \(test_uncurl_ria_access\)\ and\ not\ \(test_uncurl_store\)\ and\ not\ \(test_uncurl_remove\)\ and\ not\ \(test_uncurl_testremote\)\ and\ not\ \(test_replace_add_archive_content\)\ and\ not\ \(test_annex_remote\)\ and\ not\ \(test_export_remote\)\ and\ not\ \(test_annex_remote_autorepush\)\ and\ not\ \(test_export_remote_autorepush\)\ and\ not\ \(test_typeweb_annex\)\ and\ not\ \(test_typeweb_annex_uncompressed\)\ and\ not\ \(test_typeweb_export\)\ and\ not\ \(test_submodule_url\)\ and\ not\ \(test_uncurl_progress_reporting_to_annex\)\ and\ not\ \(test_archivist_retrieval\)\ and\ not\ \(test_archivist_retrieval_legacy\)\ and\ not\ \(test_auto_if_wanted_data_transfer_path_restriction\)\ and\ not\ \(test_auto_data_transfer\)\ and\ not\ \(test_compressed_file_stay_compressed\)\ and\ not\ \(test_delete_method\)\ and\ not\ \(test_delete_timeout\)\ and\ not\ \(test_http_url_operations\)\ and\ not\ \(test_iter_tar\)\ and\ not\ \(test_ls_file_collection_tarfile\)\ and\ not\ \(test_push_wanted\)\ and\ not\ \(test_transparent_decompression\)\ and\ not\ \(test_tree_with_broken_symlinks\)
============================= test session starts ==============================
platform linux -- Python 3.13.15, pytest-9.1.1, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
collecting ...
collecting 2 items
collecting 219 items
collected 368 items / 2 errors / 35 deselected / 333 selected

==================================== ERRORS ====================================
__ ERROR collecting datalad_next/patches/tests/test_create_sibling_ghlike.py ___
&#x27;flaky&#x27; not found in `markers` configuration option
___________ ERROR collecting datalad_next/patches/tests/test_push.py ___________
&#x27;ai_generated&#x27; not found in `markers` configuration option
=========================== short test summary info ============================
ERROR datalad_next/patches/tests/test_create_sibling_ghlike.py - Failed: &#x27;flaky&#x27; not found in `markers` configuration option
ERROR datalad_next/patches/tests/test_push.py - Failed: &#x27;ai_generated&#x27; not found in `markers` configuration option
!!!!!!!!!!!!!!!!!!! Interrupted: 2 errors during collection !!!!!!!!!!!!!!!!!!!!
======================= 35 deselected, 2 errors in 1.65s =======================</pre>

python313Packages.datashaper
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built datashaper-0.0.49-py3-none-any.whl
Finished creating a wheel...
/build/datashaper-0.0.49/dist /build/datashaper-0.0.49
Unpacking to: unpacked/datashaper-0.0.49...OK
Repacking wheel as ./datashaper-0.0.49-py3-none-any.whl...OK
/build/datashaper-0.0.49
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for datashaper-0.0.49-py3-none-any.whl
  - pandas&lt;3.0.0,&gt;=2.2.0 not satisfied by version 3.0.4</pre>

python314Packages.datalad-next
<pre>pytest flags: -m pytest --ignore-glob=datalad_next/commands/tests/test_download.py --ignore-glob=datalad_next/archive_operations/tests/test_tarfile.py -k not\ \(test_uncurl_addurl_unredirected\)\ and\ not\ \(test_uncurl\)\ and\ not\ \(test_uncurl_ria_access\)\ and\ not\ \(test_uncurl_store\)\ and\ not\ \(test_uncurl_remove\)\ and\ not\ \(test_uncurl_testremote\)\ and\ not\ \(test_replace_add_archive_content\)\ and\ not\ \(test_annex_remote\)\ and\ not\ \(test_export_remote\)\ and\ not\ \(test_annex_remote_autorepush\)\ and\ not\ \(test_export_remote_autorepush\)\ and\ not\ \(test_typeweb_annex\)\ and\ not\ \(test_typeweb_annex_uncompressed\)\ and\ not\ \(test_typeweb_export\)\ and\ not\ \(test_submodule_url\)\ and\ not\ \(test_uncurl_progress_reporting_to_annex\)\ and\ not\ \(test_archivist_retrieval\)\ and\ not\ \(test_archivist_retrieval_legacy\)\ and\ not\ \(test_auto_if_wanted_data_transfer_path_restriction\)\ and\ not\ \(test_auto_data_transfer\)\ and\ not\ \(test_compressed_file_stay_compressed\)\ and\ not\ \(test_delete_method\)\ and\ not\ \(test_delete_timeout\)\ and\ not\ \(test_http_url_operations\)\ and\ not\ \(test_iter_tar\)\ and\ not\ \(test_ls_file_collection_tarfile\)\ and\ not\ \(test_push_wanted\)\ and\ not\ \(test_transparent_decompression\)\ and\ not\ \(test_tree_with_broken_symlinks\)
============================= test session starts ==============================
platform linux -- Python 3.14.7, pytest-9.1.1, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
collecting ...
collecting 2 items
collecting 219 items
collected 368 items / 2 errors / 35 deselected / 333 selected

==================================== ERRORS ====================================
__ ERROR collecting datalad_next/patches/tests/test_create_sibling_ghlike.py ___
&#x27;flaky&#x27; not found in `markers` configuration option
___________ ERROR collecting datalad_next/patches/tests/test_push.py ___________
&#x27;ai_generated&#x27; not found in `markers` configuration option
=========================== short test summary info ============================
ERROR datalad_next/patches/tests/test_create_sibling_ghlike.py - Failed: &#x27;flaky&#x27; not found in `markers` configuration option
ERROR datalad_next/patches/tests/test_push.py - Failed: &#x27;ai_generated&#x27; not found in `markers` configuration option
!!!!!!!!!!!!!!!!!!! Interrupted: 2 errors during collection !!!!!!!!!!!!!!!!!!!!
======================= 35 deselected, 2 errors in 1.70s =======================</pre>
