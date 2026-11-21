From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] python3Packages.gpg: fix build with swig 4.5
Date: Sat, 21 Nov 2026 03:05:43 +0000
Message-ID: <591057.c7056366077@nixpkgs.nixlore.dev>
In-Reply-To: <591057@nixpkgs.nixlore.dev>
References: <591057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591057#issuecomment-7056366077
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 591057`
Commit: `5c5d23871509dbcc0c40eef3a9cfbe6434ecd65d`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- openllm

  ❌ 24 packages failed to build:

- devpi-client
- dvc
- dvc-with-remotes
- errbot
- netboxPlugins.netbox-secrets
- python313Packages.dvc
- python313Packages.gto
- python313Packages.dvc-hdfs
- python313Packages.hg-git
- python313Packages.dvclive
- python313Packages.otcextensions
- python313Packages.mmengine
- python313Packages.mmcv
- python313Packages.silver-platter
- python314Packages.dvc
- python314Packages.dvclive
- python314Packages.gto
- python314Packages.hg-git
- python314Packages.dvc-hdfs
- python314Packages.otcextensions
- python314Packages.silver-platter
- python314Packages.mmengine
- python314Packages.mmcv
- reno

  ✅ 241 packages built:

- ankiAddons.crowdanki
- alot
- bashate
- breezy
- caerbannog
- calendar-cli
- clockenstein
- errands
- barbicanclient
- git-dumper
- flatpak-builder
- cabal2nix
- glanceclient
- gnome-keysign
- heatclient
- gaphor
- html5validator
- gtg
- ironicclient
- klaus (python314Packages.klaus)
- kolla
- jenkins-job-builder
- haskellPackages.nvfetcher
- luarocks-packages-updater
- manilaclient
- magnumclient
- mistralclient
- inventree
- netbox (netbox_4_7)
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-cable-labels
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-contract
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-fms
- netboxPlugins.netbox-interface-synchronization
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- hydra
- netboxPlugins.netbox-documents
- netboxPlugins.netbox-peering-manager
- netboxPlugins.netbox-plugin-prometheus-sd
- netboxPlugins.netbox-qrcode
- netboxPlugins.netbox-reorder-rack
- netboxPlugins.netbox-rir-manager
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-security
- netboxPlugins.netbox-sqids
- netboxPlugins.netbox-topology-views
- netboxPlugins.netbox-wdm
- neutronclient
- nix-prefetch-bzr
- nix-prefetch-scripts
- nix-update-source
- netboxPlugins.netbox-facts
- netboxPlugins.netbox-napalm-plugin
- nvchecker
- openstackclient
- nvfetcher
- netboxPlugins.netbox-config-backup
- openstackclient-full
- open-web-calendar
- pimsync
- plann
- peering-manager
- padne
- netboxPlugins.netbox-notices
- poetryPlugins.poetry-plugin-export
- poetryPlugins.poetry-plugin-up
- poetryPlugins.poetry-plugin-migrate
- python313Packages.aodhclient
- poetry
- poetryPlugins.poeblix
- python313Packages.buildstream-plugins-community
- python313Packages.breezy
- python313Packages.cliff
- python313Packages.check-manifest
- poetryPlugins.poetry-plugin-shell
- python313Packages.debtcollector
- python313Packages.dulwich
- python313Packages.comet-ml
- python313Packages.caldav
- python313Packages.dvc-studio-client
- python313Packages.gpg
- python313Packages.hacking
- python313Packages.keystoneauth1
- python313Packages.jenkins-job-builder
- python313Packages.klaus
- python313Packages.kserve-storage
- python313Packages.cometx
- python313Packages.nvchecker
- python313Packages.openstackdocstheme
- python313Packages.openstacksdk
- python313Packages.os-client-config
- python313Packages.osc-lib
- python313Packages.osc-placement
- python313Packages.oslo-concurrency
- python313Packages.oslo-config
- python313Packages.oslo-context
- python313Packages.oslo-db
- python313Packages.oslo-i18n
- python313Packages.oslo-log
- python313Packages.oslo-metrics
- python313Packages.oslo-serialization
- python313Packages.oslo-utils
- python313Packages.osprofiler
- prowler
- python313Packages.pygerber
- python313Packages.pyghmi
- python313Packages.python-barbicanclient
- python313Packages.padne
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
- python313Packages.qiskit-aer
- python313Packages.qiskit-nature
- python313Packages.reno
- python313Packages.scmrepo
- python313Packages.qiskit-optimization
- python313Packages.simplekv
- python313Packages.stestr
- python313Packages.stestrCheckHook
- python313Packages.python-cinderclient
- python313Packages.qiskit-finance
- python313Packages.swh-core
- python313Packages.swh-model
- python313Packages.swh-journal
- python313Packages.swh-auth
- python313Packages.swh-scanner
- python313Packages.swh-objstorage
- python313Packages.swh-storage
- python313Packages.tempest
- python313Packages.swh-export
- python313Packages.swh-web-client
- python314Packages.buildstream-plugins-community
- python314Packages.caldav
- python314Packages.breezy
- python314Packages.cliff
- python314Packages.check-manifest
- python314Packages.aodhclient
- python314Packages.debtcollector
- python314Packages.dulwich
- python314Packages.comet-ml
- python314Packages.dvc-studio-client
- python314Packages.gpg
- python314Packages.hacking
- python314Packages.jenkins-job-builder
- python314Packages.keystoneauth1
- python314Packages.kserve-storage
- python313Packages.swh-scheduler
- python314Packages.nvchecker
- python314Packages.openstackdocstheme
- python314Packages.openstacksdk
- python314Packages.os-client-config
- python314Packages.osc-lib
- python314Packages.osc-placement
- python314Packages.oslo-concurrency
- python314Packages.oslo-config
- python314Packages.oslo-context
- python314Packages.oslo-db
- python314Packages.oslo-i18n
- python314Packages.oslo-log
- python314Packages.oslo-metrics
- python314Packages.oslo-serialization
- python314Packages.oslo-utils
- python314Packages.cometx
- python314Packages.osprofiler
- python314Packages.pygerber
- python314Packages.pyghmi
- python314Packages.python-barbicanclient
- python314Packages.python-cinderclient
- python314Packages.python-designateclient
- python314Packages.python-glanceclient
- python314Packages.padne
- python314Packages.python-ironicclient
- python314Packages.python-jenkins
- python314Packages.python-keystoneclient
- python314Packages.python-magnumclient
- python314Packages.python-manilaclient
- python314Packages.python-heatclient
- python314Packages.python-neutronclient
- python314Packages.python-novaclient
- python314Packages.python-mistralclient
- python314Packages.python-openstackclient
- python314Packages.python-swiftclient
- python314Packages.python-octaviaclient
- python314Packages.python-watcherclient
- python314Packages.python-zaqarclient
- python314Packages.python-troveclient
- python314Packages.python-zunclient
- python314Packages.qiskit-aer
- python314Packages.qiskit-nature
- python314Packages.qiskit-optimization
- python314Packages.reno
- python314Packages.scmrepo
- python314Packages.simplekv
- python314Packages.stestr
- python314Packages.stestrCheckHook
- python314Packages.qiskit-finance
- python314Packages.swh-core
- python314Packages.swh-model
- python314Packages.swh-journal
- python314Packages.swh-auth
- python314Packages.swh-scanner
- python314Packages.swh-objstorage
- python314Packages.swh-storage
- python314Packages.swh-web-client
- python314Packages.swh-export
- python314Packages.tempest
- silver-platter
- swh
- python314Packages.swh-scheduler
- swiftclient
- troveclient
- vcs2l
- watcherclient
- watchgha
- xandikos
- zeyple
- sigil
- zunclient
- python313Packages.kserve
- tests.home-assistant-components.caldav

---

Error logs: `x86_64-linux`

errbot
<pre>tests/webhooks_test.py::test_generate_certificate_creates_usable_cert
  /build/source/errbot/core_plugins/webserver.py:42: DeprecationWarning: PKey.generate_key is deprecated. You should use the key generation APIs in cryptography instead.
    pkey.generate_key(crypto.TYPE_RSA, 4096)

tests/webhooks_test.py::test_generate_certificate_creates_usable_cert
  /build/source/errbot/core_plugins/webserver.py:43: DeprecationWarning: X509.set_pubkey is deprecated. You should use cryptography&#x27;s CertificateBuilder instead.
    cert.set_pubkey(pkey)

tests/webhooks_test.py::test_generate_certificate_creates_usable_cert
  /build/source/errbot/core_plugins/webserver.py:44: DeprecationWarning: X509.sign is deprecated. You should use cryptography&#x27;s CertificateBuilder instead.
    cert.sign(pkey, &quot;sha256&quot;)

tests/webhooks_test.py::test_generate_certificate_creates_usable_cert
  /build/source/errbot/core_plugins/webserver.py:51: DeprecationWarning: dump_privatekey is deprecated. You should use the APIs in cryptography.
    f.write(crypto.dump_privatekey(crypto.FILETYPE_PEM, pkey).decode(&quot;utf-8&quot;))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/flow_e2e_test.py::test_room_flow - AssertionError: assert &#x27;Flow w3 started&#x27; in &#x27;You are in the flow w3, you ca...
=========== 1 failed, 218 passed, 5 deselected, 9 warnings in 32.31s ===========</pre>

netboxPlugins.netbox-secrets
<pre>adding &#x27;netbox_secrets/tests/test_signals.py&#x27;
adding &#x27;netbox_secrets/tests/test_utils.py&#x27;
adding &#x27;netbox_secrets/tests/test_views.py&#x27;
adding &#x27;netbox_secrets/utils/__init__.py&#x27;
adding &#x27;netbox_secrets/utils/crypto.py&#x27;
adding &#x27;netbox_secrets/utils/hashers.py&#x27;
adding &#x27;netbox_secrets/utils/helpers.py&#x27;
adding &#x27;netbox_secrets-3.1.2.dist-info/licenses/LICENSE.md&#x27;
adding &#x27;netbox_secrets-3.1.2.dist-info/METADATA&#x27;
adding &#x27;netbox_secrets-3.1.2.dist-info/WHEEL&#x27;
adding &#x27;netbox_secrets-3.1.2.dist-info/top_level.txt&#x27;
adding &#x27;netbox_secrets-3.1.2.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built netbox_secrets-3.1.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for netbox_secrets-3.1.2-py3-none-any.whl
  - pycryptodome==3.23.0 not satisfied by version 3.24.1</pre>

python313Packages.gto
<pre>0.02s setup    tests/test_index.py::test_from_url_sets_cloned_property
0.02s call     tests/test_git_utils.py::test_git_commit_specific_files_if_untracked_file_is_changed_then_new_commit
0.02s setup    tests/test_index.py::test_check_existence_repo
0.02s call     tests/test_cli.py::test_history_json_empty
0.01s setup    tests/test_tag.py::test_name_tag
0.01s setup    tests/test_cli.py::test_bad_sort_value
0.01s setup    tests/test_index.py::test_git_index_remove_virtual
0.01s call     tests/test_config.py::test_config_load_registry
0.01s call     tests/test_registry.py::test_from_url_sets_cloned_property
0.01s call     tests/test_cli.py::test_show
0.01s call     tests/test_cli.py::test_subcommand_help_shows_arguments
0.01s call     tests/test_cli.py::test_print_state
0.01s call     tests/test_cli.py::test_doctor_wrong_config
0.01s call     tests/test_index.py::test_git_index_remove_virtual

(361 durations &lt; 0.005s hidden.  Use -vv to show these durations.)
=========================== short test summary info ============================
FAILED tests/test_cli.py::test_commands_args_help - AssertionError: [&#x27;register:name&#x27;, &#x27;register:ref&#x27;, &#x27;assign:name&#x27;, &#x27;assign:re...
FAILED tests/test_cli.py::test_subcommand_help_shows_arguments - AssertionError: assert &#x27;Artifact name&#x27; in &#x27;Usage: gto register [OPTIONS] NA...
================ 2 failed, 139 passed, 49 deselected in 40.44s =================</pre>

python313Packages.hg-git
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/mfgf8il6inzz4fk90aq1zjha52mn0mjl-python3-3.13.18/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1404, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1369, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1340, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1027, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/ivlcqwrpp449hgfklsk5syp7f0rqp4sm-python3.13-hg-git-1.2.0/lib/python3.13/site-packages/hggit/__init__.py&quot;, line 163, in &lt;module&gt;
    from . import gitdirstate
  File &quot;/nix/store/ivlcqwrpp449hgfklsk5syp7f0rqp4sm-python3.13-hg-git-1.2.0/lib/python3.13/site-packages/hggit/gitdirstate.py&quot;, line 19, in &lt;module&gt;
    from . import gitrepo
  File &quot;/nix/store/ivlcqwrpp449hgfklsk5syp7f0rqp4sm-python3.13-hg-git-1.2.0/lib/python3.13/site-packages/hggit/gitrepo.py&quot;, line 20, in &lt;module&gt;
    class gitrepo(repository.peer):
                  ^^^^^^^^^^^^^^^
AttributeError: module &#x27;mercurial.interfaces.repository&#x27; has no attribute &#x27;peer&#x27;. Did you mean: &#x27;IPeer&#x27;?</pre>

python313Packages.otcextensions
<pre>======
Ran: 2376 tests in 27.0641 sec.
 - Passed: 2340
 - Skipped: 0
 - Expected Fail: 0
 - Unexpected Success: 0
 - Failed: 36
Sum of execute time for each test: 104.2528 sec.

==============
Worker Balance
==============
 - Worker 0 (297 tests) =&gt; 0:00:14.792852
 - Worker 1 (297 tests) =&gt; 0:00:17.870429
 - Worker 2 (297 tests) =&gt; 0:00:10.148423
 - Worker 3 (297 tests) =&gt; 0:00:11.773457
 - Worker 4 (297 tests) =&gt; 0:00:17.427178
 - Worker 5 (297 tests) =&gt; 0:00:10.299496
 - Worker 6 (297 tests) =&gt; 0:00:14.833635
 - Worker 7 (297 tests) =&gt; 0:00:13.249455</pre>

python313Packages.silver-platter
<pre>patching script interpreter paths in /nix/store/bvy634a2dj5hw10bazfinrcsq4plbv1h-python3.13-silver-platter-0.8.4-dist
shrinking RPATHs of ELF executables and libraries in /nix/store/qjidiyfd44zcj2m97hslp4z42wzddgwh-python3.13-silver-platter-0.8.4
shrinking /nix/store/qjidiyfd44zcj2m97hslp4z42wzddgwh-python3.13-silver-platter-0.8.4/lib/python3.13/site-packages/silver_platter.cpython-313-x86_64-linux-gnu.so
checking for references to /build/ in /nix/store/qjidiyfd44zcj2m97hslp4z42wzddgwh-python3.13-silver-platter-0.8.4...
patching script interpreter paths in /nix/store/qjidiyfd44zcj2m97hslp4z42wzddgwh-python3.13-silver-platter-0.8.4
stripping (with command strip and flags -S -p) in /nix/store/qjidiyfd44zcj2m97hslp4z42wzddgwh-python3.13-silver-platter-0.8.4/lib
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: silver_platter
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
The &#x27;silver-platter&#x27; derivation has version &#x27;0.8.4&#x27; but .dist-info/METADATA specifies version &#x27;0.5.48&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

python314Packages.gto
<pre>0.01s setup    tests/test_config.py::test_config_is_not_needed
0.01s call     tests/test_cli.py::test_print_state
0.01s setup    tests/test_cli.py::test_doctor_wrong_config
0.01s call     tests/test_registry.py::test_from_url_sets_cloned_property
0.01s setup    tests/test_cli.py::test_show_json_empty
0.01s setup    tests/test_cli.py::test_stages_json_empty
0.01s call     tests/test_cli.py::test_history_json_empty
0.01s call     tests/test_cli.py::test_bad_simple_value
0.01s setup    tests/test_registry.py::test_from_url_sets_cloned_property
0.01s setup    tests/test_index.py::test_check_existence_repo
0.01s call     tests/test_config.py::test_config_load_index
0.01s call     tests/test_cli.py::test_doctor_wrong_config
0.01s call     tests/test_index.py::test_git_index_remove_virtual
0.01s call     tests/test_cli.py::test_traceback_flag_propagates_unexpected_exception

(359 durations &lt; 0.005s hidden.  Use -vv to show these durations.)
=========================== short test summary info ============================
FAILED tests/test_cli.py::test_commands_args_help - AssertionError: [&#x27;register:name&#x27;, &#x27;register:ref&#x27;, &#x27;assign:name&#x27;, &#x27;assign:re...
FAILED tests/test_cli.py::test_subcommand_help_shows_arguments - AssertionError: assert &#x27;Artifact name&#x27; in &#x27;Usage: gto register [OPTIONS] NA...
================ 2 failed, 139 passed, 49 deselected in 40.64s =================</pre>

python314Packages.hg-git
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1406, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 763, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/lznsr2605niw0jxn886360sy1fs7i52w-python3.14-hg-git-1.2.0/lib/python3.14/site-packages/hggit/__init__.py&quot;, line 163, in &lt;module&gt;
    from . import gitdirstate
  File &quot;/nix/store/lznsr2605niw0jxn886360sy1fs7i52w-python3.14-hg-git-1.2.0/lib/python3.14/site-packages/hggit/gitdirstate.py&quot;, line 19, in &lt;module&gt;
    from . import gitrepo
  File &quot;/nix/store/lznsr2605niw0jxn886360sy1fs7i52w-python3.14-hg-git-1.2.0/lib/python3.14/site-packages/hggit/gitrepo.py&quot;, line 20, in &lt;module&gt;
    class gitrepo(repository.peer):
                  ^^^^^^^^^^^^^^^
AttributeError: module &#x27;mercurial.interfaces.repository&#x27; has no attribute &#x27;peer&#x27;. Did you mean: &#x27;IPeer&#x27;?</pre>

python314Packages.otcextensions
<pre>======
Ran: 2376 tests in 4.1991 sec.
 - Passed: 2340
 - Skipped: 0
 - Expected Fail: 0
 - Unexpected Success: 0
 - Failed: 36
Sum of execute time for each test: 24.2449 sec.

==============
Worker Balance
==============
 - Worker 0 (297 tests) =&gt; 0:00:02.987645
 - Worker 1 (297 tests) =&gt; 0:00:03.369585
 - Worker 2 (297 tests) =&gt; 0:00:02.840686
 - Worker 3 (297 tests) =&gt; 0:00:03.199353
 - Worker 4 (297 tests) =&gt; 0:00:04.128671
 - Worker 5 (297 tests) =&gt; 0:00:02.528325
 - Worker 6 (297 tests) =&gt; 0:00:03.193993
 - Worker 7 (297 tests) =&gt; 0:00:02.868008</pre>

python314Packages.silver-platter
<pre>patching script interpreter paths in /nix/store/n4l3q0mbzd3sgak4bdl7483rks9jfj3y-python3.14-silver-platter-0.8.4-dist
shrinking RPATHs of ELF executables and libraries in /nix/store/ddl0fmjm36hkj24rk9cfchg9wgxv10li-python3.14-silver-platter-0.8.4
shrinking /nix/store/ddl0fmjm36hkj24rk9cfchg9wgxv10li-python3.14-silver-platter-0.8.4/lib/python3.14/site-packages/silver_platter.cpython-314-x86_64-linux-gnu.so
checking for references to /build/ in /nix/store/ddl0fmjm36hkj24rk9cfchg9wgxv10li-python3.14-silver-platter-0.8.4...
patching script interpreter paths in /nix/store/ddl0fmjm36hkj24rk9cfchg9wgxv10li-python3.14-silver-platter-0.8.4
stripping (with command strip and flags -S -p) in /nix/store/ddl0fmjm36hkj24rk9cfchg9wgxv10li-python3.14-silver-platter-0.8.4/lib
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: silver_platter
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
The &#x27;silver-platter&#x27; derivation has version &#x27;0.8.4&#x27; but .dist-info/METADATA specifies version &#x27;0.5.48&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>
