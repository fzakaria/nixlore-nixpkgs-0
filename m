From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixos-rebuild-ng (aarch64-darwin)
Date: Wed, 08 Jul 2026 15:38:06 +0000
Message-ID: <539644.c4916519450@nixpkgs.nixlore.dev>
In-Reply-To: <539644@nixpkgs.nixlore.dev>
References: <539644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539644#issuecomment-4916519450
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to work for me:

```
$ uname -a
Darwin GEMBP054 25.5.0 Darwin Kernel Version 25.5.0: Mon Apr 27 20:39:09 PDT 2026; root:xnu-12377.121.6~2/RELEASE_ARM64_T6020 arm64

$ nix build github:nixos/nixpkgs/6edbf1a6a03e75886a6609c088801a0856449e88#nixos-rebuild-ng -L --rebuild
nixos-rebuild-ng> Sourcing python-remove-tests-dir-hook
nixos-rebuild-ng> Sourcing python-catch-conflicts-hook.sh
nixos-rebuild-ng> Sourcing python-remove-bin-bytecode-hook.sh
nixos-rebuild-ng> Sourcing pypa-build-hook
nixos-rebuild-ng> Using pypaBuildPhase
nixos-rebuild-ng> Sourcing python-runtime-deps-check-hook
nixos-rebuild-ng> Using pythonRuntimeDepsCheckHook
nixos-rebuild-ng> Sourcing pypa-install-hook
nixos-rebuild-ng> Using pypaInstallPhase
nixos-rebuild-ng> Sourcing python-imports-check-hook.sh
nixos-rebuild-ng> Using pythonImportsCheckPhase
nixos-rebuild-ng> Sourcing python-namespaces-hook
nixos-rebuild-ng> Sourcing python-catch-conflicts-hook.sh
nixos-rebuild-ng> Sourcing pytest-check-hook
nixos-rebuild-ng> Using pytestCheckPhase
nixos-rebuild-ng> Running phase: unpackPhase
nixos-rebuild-ng> unpacking source archive /nix/store/4cs00jpx30zacss8a0dl5lmfck4d56is-src
nixos-rebuild-ng> source root is src
nixos-rebuild-ng> setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "src/tests/test_utils.py"
nixos-rebuild-ng> Running phase: patchPhase
nixos-rebuild-ng> Running phase: updateAutotoolsGnuConfigScriptsPhase
nixos-rebuild-ng> Running phase: configurePhase
nixos-rebuild-ng> no configure script, doing nothing
nixos-rebuild-ng> Running phase: buildPhase
nixos-rebuild-ng> Executing pypaBuildPhase
nixos-rebuild-ng> Creating a wheel...
nixos-rebuild-ng> pypa build flags: --no-isolation --outdir dist/ --wheel
nixos-rebuild-ng> * Getting build dependencies for wheel...
nixos-rebuild-ng> running egg_info
nixos-rebuild-ng> creating nixos_rebuild.egg-info
nixos-rebuild-ng> writing nixos_rebuild.egg-info/PKG-INFO
nixos-rebuild-ng> writing dependency_links to nixos_rebuild.egg-info/dependency_links.txt
nixos-rebuild-ng> writing entry points to nixos_rebuild.egg-info/entry_points.txt
nixos-rebuild-ng> writing top-level names to nixos_rebuild.egg-info/top_level.txt
nixos-rebuild-ng> writing manifest file 'nixos_rebuild.egg-info/SOURCES.txt'
nixos-rebuild-ng> reading manifest file 'nixos_rebuild.egg-info/SOURCES.txt'
nixos-rebuild-ng> writing manifest file 'nixos_rebuild.egg-info/SOURCES.txt'
nixos-rebuild-ng> * Building wheel...
nixos-rebuild-ng> running bdist_wheel
nixos-rebuild-ng> running build
nixos-rebuild-ng> running build_py
nixos-rebuild-ng> creating build/lib/nixos_rebuild
nixos-rebuild-ng> copying nixos_rebuild/services.py -> build/lib/nixos_rebuild
nixos-rebuild-ng> copying nixos_rebuild/nix.py -> build/lib/nixos_rebuild
nixos-rebuild-ng> copying nixos_rebuild/models.py -> build/lib/nixos_rebuild
nixos-rebuild-ng> copying nixos_rebuild/constants.py -> build/lib/nixos_rebuild
nixos-rebuild-ng> copying nixos_rebuild/tmpdir.py -> build/lib/nixos_rebuild
nixos-rebuild-ng> copying nixos_rebuild/__init__.py -> build/lib/nixos_rebuild
nixos-rebuild-ng> copying nixos_rebuild/utils.py -> build/lib/nixos_rebuild
nixos-rebuild-ng> copying nixos_rebuild/elevate.py -> build/lib/nixos_rebuild
nixos-rebuild-ng> copying nixos_rebuild/process.py -> build/lib/nixos_rebuild
nixos-rebuild-ng> copying nixos_rebuild/__main__.py -> build/lib/nixos_rebuild
nixos-rebuild-ng> running egg_info
nixos-rebuild-ng> writing nixos_rebuild.egg-info/PKG-INFO
nixos-rebuild-ng> writing dependency_links to nixos_rebuild.egg-info/dependency_links.txt
nixos-rebuild-ng> writing entry points to nixos_rebuild.egg-info/entry_points.txt
nixos-rebuild-ng> writing top-level names to nixos_rebuild.egg-info/top_level.txt
nixos-rebuild-ng> reading manifest file 'nixos_rebuild.egg-info/SOURCES.txt'
nixos-rebuild-ng> writing manifest file 'nixos_rebuild.egg-info/SOURCES.txt'
nixos-rebuild-ng> copying nixos_rebuild/repl.nix.template -> build/lib/nixos_rebuild
nixos-rebuild-ng> installing to build/bdist.macosx-14.0-arm64/wheel
nixos-rebuild-ng> running install
nixos-rebuild-ng> running install_lib
nixos-rebuild-ng> creating build/bdist.macosx-14.0-arm64/wheel
nixos-rebuild-ng> creating build/bdist.macosx-14.0-arm64/wheel/nixos_rebuild
nixos-rebuild-ng> copying build/lib/nixos_rebuild/services.py -> build/bdist.macosx-14.0-arm64/wheel/./nixos_rebuild
nixos-rebuild-ng> copying build/lib/nixos_rebuild/nix.py -> build/bdist.macosx-14.0-arm64/wheel/./nixos_rebuild
nixos-rebuild-ng> copying build/lib/nixos_rebuild/models.py -> build/bdist.macosx-14.0-arm64/wheel/./nixos_rebuild
nixos-rebuild-ng> copying build/lib/nixos_rebuild/constants.py -> build/bdist.macosx-14.0-arm64/wheel/./nixos_rebuild
nixos-rebuild-ng> copying build/lib/nixos_rebuild/tmpdir.py -> build/bdist.macosx-14.0-arm64/wheel/./nixos_rebuild
nixos-rebuild-ng> copying build/lib/nixos_rebuild/__init__.py -> build/bdist.macosx-14.0-arm64/wheel/./nixos_rebuild
nixos-rebuild-ng> copying build/lib/nixos_rebuild/repl.nix.template -> build/bdist.macosx-14.0-arm64/wheel/./nixos_rebuild
nixos-rebuild-ng> copying build/lib/nixos_rebuild/utils.py -> build/bdist.macosx-14.0-arm64/wheel/./nixos_rebuild
nixos-rebuild-ng> copying build/lib/nixos_rebuild/elevate.py -> build/bdist.macosx-14.0-arm64/wheel/./nixos_rebuild
nixos-rebuild-ng> copying build/lib/nixos_rebuild/process.py -> build/bdist.macosx-14.0-arm64/wheel/./nixos_rebuild
nixos-rebuild-ng> copying build/lib/nixos_rebuild/__main__.py -> build/bdist.macosx-14.0-arm64/wheel/./nixos_rebuild
nixos-rebuild-ng> running install_egg_info
nixos-rebuild-ng> Copying nixos_rebuild.egg-info to build/bdist.macosx-14.0-arm64/wheel/./nixos_rebuild-0.0.0-py3.13.egg-info
nixos-rebuild-ng> running install_scripts
nixos-rebuild-ng> creating build/bdist.macosx-14.0-arm64/wheel/nixos_rebuild-0.0.0.dist-info/WHEEL
nixos-rebuild-ng> creating '/nix/var/nix/builds/nix-8171-3010244737/src/dist/.tmp-o8tk0ofa/nixos_rebuild-0.0.0-py3-none-any.whl' and adding 'build/bdist.macosx-14.0-arm64/wheel' to it
nixos-rebuild-ng> adding 'nixos_rebuild/__init__.py'
nixos-rebuild-ng> adding 'nixos_rebuild/__main__.py'
nixos-rebuild-ng> adding 'nixos_rebuild/constants.py'
nixos-rebuild-ng> adding 'nixos_rebuild/elevate.py'
nixos-rebuild-ng> adding 'nixos_rebuild/models.py'
nixos-rebuild-ng> adding 'nixos_rebuild/nix.py'
nixos-rebuild-ng> adding 'nixos_rebuild/process.py'
nixos-rebuild-ng> adding 'nixos_rebuild/repl.nix.template'
nixos-rebuild-ng> adding 'nixos_rebuild/services.py'
nixos-rebuild-ng> adding 'nixos_rebuild/tmpdir.py'
nixos-rebuild-ng> adding 'nixos_rebuild/utils.py'
nixos-rebuild-ng> adding 'nixos_rebuild-0.0.0.dist-info/METADATA'
nixos-rebuild-ng> adding 'nixos_rebuild-0.0.0.dist-info/WHEEL'
nixos-rebuild-ng> adding 'nixos_rebuild-0.0.0.dist-info/entry_points.txt'
nixos-rebuild-ng> adding 'nixos_rebuild-0.0.0.dist-info/top_level.txt'
nixos-rebuild-ng> adding 'nixos_rebuild-0.0.0.dist-info/RECORD'
nixos-rebuild-ng> removing build/bdist.macosx-14.0-arm64/wheel
nixos-rebuild-ng> Successfully built nixos_rebuild-0.0.0-py3-none-any.whl
nixos-rebuild-ng> Finished creating a wheel...
nixos-rebuild-ng> Finished executing pypaBuildPhase
nixos-rebuild-ng> Running phase: pythonRuntimeDepsCheckHook
nixos-rebuild-ng> Executing pythonRuntimeDepsCheck
nixos-rebuild-ng> Checking runtime dependencies for nixos_rebuild-0.0.0-py3-none-any.whl
nixos-rebuild-ng> Finished executing pythonRuntimeDepsCheck
nixos-rebuild-ng> Running phase: installPhase
nixos-rebuild-ng> Executing pypaInstallPhase
nixos-rebuild-ng> Successfully installed nixos_rebuild-0.0.0-py3-none-any.whl
nixos-rebuild-ng> Finished executing pypaInstallPhase
nixos-rebuild-ng> Running phase: pythonOutputDistPhase
nixos-rebuild-ng> Executing pythonOutputDistPhase
nixos-rebuild-ng> Finished executing pythonOutputDistPhase
nixos-rebuild-ng> Running phase: fixupPhase
nixos-rebuild-ng> checking for references to /nix/var/nix/builds/nix-8171-3010244737/ in /nix/store/g9gi8736msk9yv7xgic9n74psrypc5dh-nixos-rebuild-ng-26.11...
nixos-rebuild-ng> gzipping man pages under /nix/store/g9gi8736msk9yv7xgic9n74psrypc5dh-nixos-rebuild-ng-26.11/share/man/
nixos-rebuild-ng> patching script interpreter paths in /nix/store/g9gi8736msk9yv7xgic9n74psrypc5dh-nixos-rebuild-ng-26.11
nixos-rebuild-ng> stripping (with command strip and flags -S) in  /nix/store/g9gi8736msk9yv7xgic9n74psrypc5dh-nixos-rebuild-ng-26.11/lib /nix/store/g9gi8736msk9yv7xgic9n74psrypc5dh-nixos-rebuild-ng-26.11/bin
nixos-rebuild-ng> checking for references to /nix/var/nix/builds/nix-8171-3010244737/ in /nix/store/2znypahrb9qhgv04v7bgx4ddppqxi81j-nixos-rebuild-ng-26.11-dist...
nixos-rebuild-ng> patching script interpreter paths in /nix/store/2znypahrb9qhgv04v7bgx4ddppqxi81j-nixos-rebuild-ng-26.11-dist
nixos-rebuild-ng> Rewriting #!/nix/store/mfkdmplffnbc0av8r6pknl796a6b1r2n-python3-3.13.13/bin/python3.13 to #!/nix/store/mfkdmplffnbc0av8r6pknl796a6b1r2n-python3-3.13.13
nixos-rebuild-ng> wrapping `/nix/store/g9gi8736msk9yv7xgic9n74psrypc5dh-nixos-rebuild-ng-26.11/bin/nixos-rebuild'...
nixos-rebuild-ng> Executing pythonRemoveTestsDir
nixos-rebuild-ng> Finished executing pythonRemoveTestsDir
nixos-rebuild-ng> Running phase: installCheckPhase
nixos-rebuild-ng> no Makefile or custom installCheckPhase, doing nothing
nixos-rebuild-ng> Running phase: pythonCatchConflictsPhase
nixos-rebuild-ng> Running phase: pythonRemoveBinBytecodePhase
nixos-rebuild-ng> Running phase: pythonImportsCheckPhase
nixos-rebuild-ng> Executing pythonImportsCheckPhase
nixos-rebuild-ng> Running phase: pytestCheckPhase
nixos-rebuild-ng> Executing pytestCheckPhase
nixos-rebuild-ng> pytest flags: -m pytest -vv
nixos-rebuild-ng> ============================= test session starts ==============================
nixos-rebuild-ng> platform darwin -- Python 3.13.13, pytest-9.0.3, pluggy-1.6.0 -- /nix/store/mfkdmplffnbc0av8r6pknl796a6b1r2n-python3-3.13.13/bin/python3.13
nixos-rebuild-ng> cachedir: .pytest_cache
nixos-rebuild-ng> rootdir: /nix/var/nix/builds/nix-8171-3010244737/src
nixos-rebuild-ng> configfile: pyproject.toml
nixos-rebuild-ng> collected 72 items
nixos-rebuild-ng>
nixos-rebuild-ng> tests/test_elevate.py::test_no_elevator PASSED                           [  1%]
nixos-rebuild-ng> tests/test_elevate.py::test_sudo_elevator PASSED                         [  2%]
nixos-rebuild-ng> tests/test_elevate.py::test_sudo_elevator_extra_opts PASSED              [  4%]
nixos-rebuild-ng> tests/test_elevate.py::test_run0_elevator PASSED                         [  5%]
nixos-rebuild-ng> tests/test_elevate.py::test_run0_elevator_remote PASSED                  [  6%]
nixos-rebuild-ng> tests/test_elevate.py::test_run0_for_target_config PASSED                [  8%]
nixos-rebuild-ng> tests/test_elevate.py::test_elevator_kind PASSED                         [  9%]
nixos-rebuild-ng> tests/test_elevate.py::test_with_prompted_password PASSED                [ 11%]
nixos-rebuild-ng> tests/test_main.py::test_parse_args_elevate PASSED                       [ 12%]
nixos-rebuild-ng> tests/test_main.py::test_parse_args PASSED                               [ 13%]
nixos-rebuild-ng> tests/test_main.py::test_execute_nix_boot PASSED                         [ 15%]
nixos-rebuild-ng> tests/test_main.py::test_execute_nix_build PASSED                        [ 16%]
nixos-rebuild-ng> tests/test_main.py::test_execute_nix_build_vm PASSED                     [ 18%]
nixos-rebuild-ng> tests/test_main.py::test_execute_nix_build_image_flake PASSED            [ 19%]
nixos-rebuild-ng> tests/test_main.py::test_execute_nix_switch_flake PASSED                 [ 20%]
nixos-rebuild-ng> tests/test_main.py::test_execute_nix_switch_build_target_host PASSED     [ 22%]
nixos-rebuild-ng> tests/test_main.py::test_execute_nix_switch_flake_target_host PASSED     [ 23%]
nixos-rebuild-ng> tests/test_main.py::test_execute_nix_switch_flake_build_host PASSED      [ 25%]
nixos-rebuild-ng> tests/test_main.py::test_execute_switch_rollback PASSED                  [ 26%]
nixos-rebuild-ng> tests/test_main.py::test_execute_build PASSED                            [ 27%]
nixos-rebuild-ng> tests/test_main.py::test_execute_build_dry_run_build_and_target_remote PASSED [ 29%]
nixos-rebuild-ng> tests/test_main.py::test_execute_test_flake PASSED                       [ 30%]
nixos-rebuild-ng> tests/test_main.py::test_execute_test_rollback PASSED                    [ 31%]
nixos-rebuild-ng> tests/test_main.py::test_execute_switch_store_path PASSED                [ 33%]
nixos-rebuild-ng> tests/test_main.py::test_execute_switch_store_path_target_host PASSED    [ 34%]
nixos-rebuild-ng> tests/test_models.py::test_build_attr_from_arg PASSED                    [ 36%]
nixos-rebuild-ng> tests/test_models.py::test_build_attr_to_attr PASSED                     [ 37%]
nixos-rebuild-ng> tests/test_models.py::test_flake_parse PASSED                            [ 38%]
nixos-rebuild-ng> tests/test_models.py::test_flake_to_attr PASSED                          [ 40%]
nixos-rebuild-ng> tests/test_models.py::test_flake__str__ PASSED                           [ 41%]
nixos-rebuild-ng> tests/test_models.py::test_flake_resolve_path_if_exists PASSED           [ 43%]
nixos-rebuild-ng> tests/test_models.py::test_flake_from_arg PASSED                         [ 44%]
nixos-rebuild-ng> tests/test_models.py::test_profile_from_arg PASSED                       [ 45%]
nixos-rebuild-ng> tests/test_models.py::test_grouped_nix_args_flake_build_flags PASSED     [ 47%]
nixos-rebuild-ng> tests/test_nix.py::test_build PASSED                                     [ 48%]
nixos-rebuild-ng> tests/test_nix.py::test_build_flake PASSED                               [ 50%]
nixos-rebuild-ng> tests/test_nix.py::test_build_remote PASSED                              [ 51%]
nixos-rebuild-ng> tests/test_nix.py::test_build_remote_flake PASSED                        [ 52%]
nixos-rebuild-ng> tests/test_nix.py::test_copy_closure PASSED                              [ 54%]
nixos-rebuild-ng> tests/test_nix.py::test_edit PASSED                                      [ 55%]
nixos-rebuild-ng> tests/test_nix.py::test_edit_flake PASSED                                [ 56%]
nixos-rebuild-ng> tests/test_nix.py::test_get_build_image_variants PASSED                  [ 58%]
nixos-rebuild-ng> tests/test_nix.py::test_get_build_image_variants_flake PASSED            [ 59%]
nixos-rebuild-ng> tests/test_nix.py::test_get_nixpkgs_rev PASSED                           [ 61%]
nixos-rebuild-ng> tests/test_nix.py::test_get_generations PASSED                           [ 62%]
nixos-rebuild-ng> tests/test_nix.py::test_get_generations_with_profile PASSED              [ 63%]
nixos-rebuild-ng> tests/test_nix.py::test_get_generations_from_nix_env PASSED              [ 65%]
nixos-rebuild-ng> tests/test_nix.py::test_list_generations PASSED                          [ 66%]
nixos-rebuild-ng> tests/test_nix.py::test_diff_closures PASSED                             [ 68%]
nixos-rebuild-ng> tests/test_nix.py::test_repl PASSED                                      [ 69%]
nixos-rebuild-ng> tests/test_nix.py::test_repl_flake PASSED                                [ 70%]
nixos-rebuild-ng> tests/test_nix.py::test_rollback PASSED                                  [ 72%]
nixos-rebuild-ng> tests/test_nix.py::test_rollback_temporary_profile PASSED                [ 73%]
nixos-rebuild-ng> tests/test_nix.py::test_set_profile PASSED                               [ 75%]
nixos-rebuild-ng> tests/test_nix.py::test_switch_to_configuration_without_systemd_run PASSED [ 76%]
nixos-rebuild-ng> tests/test_nix.py::test_switch_to_configuration_without_systemd_run_env_var PASSED [ 77%]
nixos-rebuild-ng> tests/test_nix.py::test_switch_to_configuration_with_systemd_run PASSED  [ 79%]
nixos-rebuild-ng> tests/test_nix.py::test_upgrade_channels PASSED                          [ 80%]
nixos-rebuild-ng> tests/test_process.py::test_remote_env_shell_argv PASSED                 [ 81%]
nixos-rebuild-ng> tests/test_process.py::test_run_wrapper PASSED                           [ 83%]
nixos-rebuild-ng> tests/test_process.py::test__kill_long_running_ssh_process PASSED        [ 84%]
nixos-rebuild-ng> tests/test_process.py::test_remote_from_name PASSED                      [ 86%]
nixos-rebuild-ng> tests/test_process.py::test_ssh_host PASSED                              [ 87%]
nixos-rebuild-ng> tests/test_process.py::test_run_wrapper_run0 PASSED                      [ 88%]
nixos-rebuild-ng> tests/test_process.py::test_custom_sudo_args PASSED                      [ 90%]
nixos-rebuild-ng> tests/test_services.py::test_reexec PASSED                               [ 91%]
nixos-rebuild-ng> tests/test_services.py::test_reexec_flake PASSED                         [ 93%]
nixos-rebuild-ng> tests/test_services.py::test_reexec_skip_if_already_reexec PASSED        [ 94%]
nixos-rebuild-ng> tests/test_tmpdir.py::test_make_tmpdir PASSED                            [ 95%]
nixos-rebuild-ng> tests/test_utils.py::test_dict_to_flags PASSED                           [ 97%]
nixos-rebuild-ng> tests/test_utils.py::test_remap_dicts PASSED                             [ 98%]
nixos-rebuild-ng> tests/test_utils.py::test_tabulate PASSED                                [100%]
nixos-rebuild-ng>
nixos-rebuild-ng> ============================== 72 passed in 0.26s ==============================
nixos-rebuild-ng> Finished executing pytestCheckPhase
nixos-rebuild-ng> Running phase: pytestcachePhase
nixos-rebuild-ng> Running phase: pytestRemoveBytecodePhase
```
