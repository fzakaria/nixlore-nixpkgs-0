From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixos-rebuild-ng (darwin, sandbox issue)
Date: Mon, 20 Apr 2026 20:58:39 +0000
Message-ID: <511860.c4284244097@nixpkgs.nixlore.dev>
In-Reply-To: <511860@nixpkgs.nixlore.dev>
References: <511860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511860#issuecomment-4284244097
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to works fine to me?
```
$ nix-build -A nixos-rebuild-ng --option sandbox true
this derivation will be built:
  /nix/store/bj4v9d56yi3gzjqfq3yjxlp7bi7rigbp-nixos-rebuild-ng-26.05.drv
these 31 paths will be fetched (5.3 MiB download, 34.0 MiB unpacked):
  /nix/store/r1ql0pxrxlf68qzj312h2n7b5m31xph8-die-hook
  /nix/store/rkl1hdq15kw78sqx5qj7db5lj4vfnddb-ensure-newer-sources-hook
  /nix/store/npik79mglwyyyw04cjla0layv6qck71p-install-shell-files
  /nix/store/4wghrxpzaa1hfi12z8xz5yyg4hwr6g79-make-shell-wrapper-hook
  /nix/store/sqbiyczl9gl2b1yyvdslrdn04m5qrn87-nix-2.34.6+1
  /nix/store/xfvg4gn5bh1fc1nxcbaf8sd0mz3klkdy-nix-2.34.6+1
  /nix/store/kvgf47hg79f4ih93kyyfvvvfq6cqs2w6-pypa-build-hook.sh
  /nix/store/xwk4dwnhxy8yig7wb0g61pszwcygbq02-pypa-install-hook
  /nix/store/hq4mfaanf62gjmsxys44jcsd79v8905a-pytest-check-hook
  /nix/store/79y5hanynliijvk8q5ri5xrvm3il4mhf-python-catch-conflicts-hook
  /nix/store/vf0fj0ha7xq1ijxqwj1xkfr87xsyjk6l-python-imports-check-hook.sh
  /nix/store/v26mj2b99h1lpm9z5vscirip01bqi2z7-python-namespaces-hook.sh
  /nix/store/2gj4m6gb9kx8s7gni60p890cv1xq19sv-python-output-dist-hook
  /nix/store/vf4j3lwzn8jbyf0f3iiryv66gbcp401m-python-remove-bin-bytecode-hook
  /nix/store/w1bv2jclqj9b0l461wwgxr5p1rva4rrx-python-remove-tests-dir-hook
  /nix/store/r08n4r0ldlqs7c41jqijkgbs3qv4cr5v-python-runtime-deps-check-hook.sh
  /nix/store/2j20nirymay179ajijmg3672iaxcg72q-python3.13-build-1.4.0
  /nix/store/h13pyxxypn04nizg8fk3698nmal2y6y2-python3.13-iniconfig-2.3.0
  /nix/store/6pn9hpfwr1ra9gj50dav9ra8qxxy30m0-python3.13-installer-0.7.0
  /nix/store/29lf76hb6m1wa4qpx2qyd5bvh90n6v0p-python3.13-packaging-25.0
  /nix/store/xsd4b4zz9cqp44s0xzh0410wd20b388h-python3.13-pluggy-1.6.0
  /nix/store/2ldlpawwgixqfk5vy028sysb1bp80g28-python3.13-pygments-2.19.2
  /nix/store/iz5vbc8jzsangl0xcc0hwhb22andzpsd-python3.13-pyproject-hooks-1.2.0
  /nix/store/0xm2ndxjgabk4h0j78xix5grswigdk0q-python3.13-pytest-9.0.2
  /nix/store/i3kmg2dsjgxn8ff1ng3vmn0pslk9sjgz-python3.13-setuptools-80.10.1
  /nix/store/w8ywjyi3fpksb2pm1a2cg8va0lp5bfji-python3.13-shtab-1.8.0
  /nix/store/snfc5c898ynd5nz9xii7gvbqx24jsdj3-python3.13-wheel-0.46.1
  /nix/store/0hdbl79vwgfsi6kk4syg02s3bahfx00l-scdoc-1.11.4
  /nix/store/zbdqqfb0msvn084ixzrlam5pcpc6nyzg-scdoc-1.11.4-dev
  /nix/store/4c9ajc7qmxd8kaanj1c9v0fbi60bn805-stdenv-darwin
  /nix/store/g5yrps9d5ggz3w7facc6hplk57pzxvdw-wrap-python-hook
copying path '/nix/store/npik79mglwyyyw04cjla0layv6qck71p-install-shell-files' from 'https://cache.nixos.org'...
copying path '/nix/store/w1bv2jclqj9b0l461wwgxr5p1rva4rrx-python-remove-tests-dir-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/2gj4m6gb9kx8s7gni60p890cv1xq19sv-python-output-dist-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/vf4j3lwzn8jbyf0f3iiryv66gbcp401m-python-remove-bin-bytecode-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/0hdbl79vwgfsi6kk4syg02s3bahfx00l-scdoc-1.11.4' from 'https://cache.nixos.org'...
copying path '/nix/store/r1ql0pxrxlf68qzj312h2n7b5m31xph8-die-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/rkl1hdq15kw78sqx5qj7db5lj4vfnddb-ensure-newer-sources-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/79y5hanynliijvk8q5ri5xrvm3il4mhf-python-catch-conflicts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/vf0fj0ha7xq1ijxqwj1xkfr87xsyjk6l-python-imports-check-hook.sh' from 'https://cache.nixos.org'...
copying path '/nix/store/v26mj2b99h1lpm9z5vscirip01bqi2z7-python-namespaces-hook.sh' from 'https://cache.nixos.org'...
copying path '/nix/store/i3kmg2dsjgxn8ff1ng3vmn0pslk9sjgz-python3.13-setuptools-80.10.1' from 'https://cache.nixos.org'...
copying path '/nix/store/w8ywjyi3fpksb2pm1a2cg8va0lp5bfji-python3.13-shtab-1.8.0' from 'https://cache.nixos.org'...
copying path '/nix/store/xfvg4gn5bh1fc1nxcbaf8sd0mz3klkdy-nix-2.34.6+1' from 'https://cache.nixos.org'...
copying path '/nix/store/6pn9hpfwr1ra9gj50dav9ra8qxxy30m0-python3.13-installer-0.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/4c9ajc7qmxd8kaanj1c9v0fbi60bn805-stdenv-darwin' from 'https://cache.nixos.org'...
copying path '/nix/store/29lf76hb6m1wa4qpx2qyd5bvh90n6v0p-python3.13-packaging-25.0' from 'https://cache.nixos.org'...
copying path '/nix/store/h13pyxxypn04nizg8fk3698nmal2y6y2-python3.13-iniconfig-2.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/2ldlpawwgixqfk5vy028sysb1bp80g28-python3.13-pygments-2.19.2' from 'https://cache.nixos.org'...
copying path '/nix/store/xsd4b4zz9cqp44s0xzh0410wd20b388h-python3.13-pluggy-1.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/iz5vbc8jzsangl0xcc0hwhb22andzpsd-python3.13-pyproject-hooks-1.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/snfc5c898ynd5nz9xii7gvbqx24jsdj3-python3.13-wheel-0.46.1' from 'https://cache.nixos.org'...
copying path '/nix/store/4wghrxpzaa1hfi12z8xz5yyg4hwr6g79-make-shell-wrapper-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/r08n4r0ldlqs7c41jqijkgbs3qv4cr5v-python-runtime-deps-check-hook.sh' from 'https://cache.nixos.org'...
copying path '/nix/store/g5yrps9d5ggz3w7facc6hplk57pzxvdw-wrap-python-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/2j20nirymay179ajijmg3672iaxcg72q-python3.13-build-1.4.0' from 'https://cache.nixos.org'...
copying path '/nix/store/zbdqqfb0msvn084ixzrlam5pcpc6nyzg-scdoc-1.11.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/xwk4dwnhxy8yig7wb0g61pszwcygbq02-pypa-install-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/sqbiyczl9gl2b1yyvdslrdn04m5qrn87-nix-2.34.6+1' from 'https://cache.nixos.org'...
copying path '/nix/store/kvgf47hg79f4ih93kyyfvvvfq6cqs2w6-pypa-build-hook.sh' from 'https://cache.nixos.org'...
copying path '/nix/store/0xm2ndxjgabk4h0j78xix5grswigdk0q-python3.13-pytest-9.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/hq4mfaanf62gjmsxys44jcsd79v8905a-pytest-check-hook' from 'https://cache.nixos.org'...
building '/nix/store/bj4v9d56yi3gzjqfq3yjxlp7bi7rigbp-nixos-rebuild-ng-26.05.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
unpacking source archive /nix/store/h36f92qchvq3iq4p45ip0bwsri3jq2xp-src
source root is src
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "src/tests/test_utils.py"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
running egg_info
creating nixos_rebuild.egg-info
writing nixos_rebuild.egg-info/PKG-INFO
writing dependency_links to nixos_rebuild.egg-info/dependency_links.txt
writing entry points to nixos_rebuild.egg-info/entry_points.txt
writing top-level names to nixos_rebuild.egg-info/top_level.txt
writing manifest file 'nixos_rebuild.egg-info/SOURCES.txt'
reading manifest file 'nixos_rebuild.egg-info/SOURCES.txt'
writing manifest file 'nixos_rebuild.egg-info/SOURCES.txt'
* Building wheel...
running bdist_wheel
running build
running build_py
creating build/lib/nixos_rebuild
copying nixos_rebuild/services.py -> build/lib/nixos_rebuild
copying nixos_rebuild/nix.py -> build/lib/nixos_rebuild
copying nixos_rebuild/models.py -> build/lib/nixos_rebuild
copying nixos_rebuild/constants.py -> build/lib/nixos_rebuild
copying nixos_rebuild/tmpdir.py -> build/lib/nixos_rebuild
copying nixos_rebuild/__init__.py -> build/lib/nixos_rebuild
copying nixos_rebuild/utils.py -> build/lib/nixos_rebuild
copying nixos_rebuild/process.py -> build/lib/nixos_rebuild
copying nixos_rebuild/__main__.py -> build/lib/nixos_rebuild
running egg_info
writing nixos_rebuild.egg-info/PKG-INFO
writing dependency_links to nixos_rebuild.egg-info/dependency_links.txt
writing entry points to nixos_rebuild.egg-info/entry_points.txt
writing top-level names to nixos_rebuild.egg-info/top_level.txt
reading manifest file 'nixos_rebuild.egg-info/SOURCES.txt'
writing manifest file 'nixos_rebuild.egg-info/SOURCES.txt'
copying nixos_rebuild/repl.nix.template -> build/lib/nixos_rebuild
installing to build/bdist.macosx-14.0-arm64/wheel
running install
running install_lib
creating build/bdist.macosx-14.0-arm64/wheel
creating build/bdist.macosx-14.0-arm64/wheel/nixos_rebuild
copying build/lib/nixos_rebuild/services.py -> build/bdist.macosx-14.0-arm64/wheel/./nixos_rebuild
copying build/lib/nixos_rebuild/nix.py -> build/bdist.macosx-14.0-arm64/wheel/./nixos_rebuild
copying build/lib/nixos_rebuild/models.py -> build/bdist.macosx-14.0-arm64/wheel/./nixos_rebuild
copying build/lib/nixos_rebuild/constants.py -> build/bdist.macosx-14.0-arm64/wheel/./nixos_rebuild
copying build/lib/nixos_rebuild/tmpdir.py -> build/bdist.macosx-14.0-arm64/wheel/./nixos_rebuild
copying build/lib/nixos_rebuild/__init__.py -> build/bdist.macosx-14.0-arm64/wheel/./nixos_rebuild
copying build/lib/nixos_rebuild/repl.nix.template -> build/bdist.macosx-14.0-arm64/wheel/./nixos_rebuild
copying build/lib/nixos_rebuild/utils.py -> build/bdist.macosx-14.0-arm64/wheel/./nixos_rebuild
copying build/lib/nixos_rebuild/process.py -> build/bdist.macosx-14.0-arm64/wheel/./nixos_rebuild
copying build/lib/nixos_rebuild/__main__.py -> build/bdist.macosx-14.0-arm64/wheel/./nixos_rebuild
running install_egg_info
Copying nixos_rebuild.egg-info to build/bdist.macosx-14.0-arm64/wheel/./nixos_rebuild-0.0.0-py3.13.egg-info
running install_scripts
creating build/bdist.macosx-14.0-arm64/wheel/nixos_rebuild-0.0.0.dist-info/WHEEL
creating '/nix/var/nix/builds/nix-93833-538159649/src/dist/.tmp-onxyaw_0/nixos_rebuild-0.0.0-py3-none-any.whl' and adding 'build/bdist.macosx-14.0-arm64/wheel' to it
adding 'nixos_rebuild/__init__.py'
adding 'nixos_rebuild/__main__.py'
adding 'nixos_rebuild/constants.py'
adding 'nixos_rebuild/models.py'
adding 'nixos_rebuild/nix.py'
adding 'nixos_rebuild/process.py'
adding 'nixos_rebuild/repl.nix.template'
adding 'nixos_rebuild/services.py'
adding 'nixos_rebuild/tmpdir.py'
adding 'nixos_rebuild/utils.py'
adding 'nixos_rebuild-0.0.0.dist-info/METADATA'
adding 'nixos_rebuild-0.0.0.dist-info/WHEEL'
adding 'nixos_rebuild-0.0.0.dist-info/entry_points.txt'
adding 'nixos_rebuild-0.0.0.dist-info/top_level.txt'
adding 'nixos_rebuild-0.0.0.dist-info/RECORD'
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built nixos_rebuild-0.0.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for nixos_rebuild-0.0.0-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed nixos_rebuild-0.0.0-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
checking for references to /nix/var/nix/builds/nix-93833-538159649/ in /nix/store/7a51gi6ibvb0k3rl77ms7g3rk4ypr21f-nixos-rebuild-ng-26.05...
gzipping man pages under /nix/store/7a51gi6ibvb0k3rl77ms7g3rk4ypr21f-nixos-rebuild-ng-26.05/share/man/
patching script interpreter paths in /nix/store/7a51gi6ibvb0k3rl77ms7g3rk4ypr21f-nixos-rebuild-ng-26.05
stripping (with command strip and flags -S) in  /nix/store/7a51gi6ibvb0k3rl77ms7g3rk4ypr21f-nixos-rebuild-ng-26.05/lib /nix/store/7a51gi6ibvb0k3rl77ms7g3rk4ypr21f-nixos-rebuild-ng-26.05/bin
checking for references to /nix/var/nix/builds/nix-93833-538159649/ in /nix/store/icxyadmsjh118yqnmpaxyasa7fpflp5s-nixos-rebuild-ng-26.05-dist...
patching script interpreter paths in /nix/store/icxyadmsjh118yqnmpaxyasa7fpflp5s-nixos-rebuild-ng-26.05-dist
Rewriting #!/nix/store/qabiwfbf61gaky68k0klvyjvd8zavmxb-python3-3.13.12/bin/python3.13 to #!/nix/store/qabiwfbf61gaky68k0klvyjvd8zavmxb-python3-3.13.12
wrapping `/nix/store/7a51gi6ibvb0k3rl77ms7g3rk4ypr21f-nixos-rebuild-ng-26.05/bin/nixos-rebuild'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest -vv
============================= test session starts ==============================
platform darwin -- Python 3.13.12, pytest-9.0.2, pluggy-1.6.0 -- /nix/store/qabiwfbf61gaky68k0klvyjvd8zavmxb-python3-3.13.12/bin/python3.13
cachedir: .pytest_cache
rootdir: /nix/var/nix/builds/nix-93833-538159649/src
configfile: pyproject.toml
collected 60 items

tests/test_main.py::test_parse_args PASSED                               [  1%]
tests/test_main.py::test_execute_nix_boot PASSED                         [  3%]
tests/test_main.py::test_execute_nix_build PASSED                        [  5%]
tests/test_main.py::test_execute_nix_build_vm PASSED                     [  6%]
tests/test_main.py::test_execute_nix_build_image_flake PASSED            [  8%]
tests/test_main.py::test_execute_nix_switch_flake PASSED                 [ 10%]
tests/test_main.py::test_execute_nix_switch_build_target_host PASSED     [ 11%]
tests/test_main.py::test_execute_nix_switch_flake_target_host PASSED     [ 13%]
tests/test_main.py::test_execute_nix_switch_flake_build_host PASSED      [ 15%]
tests/test_main.py::test_execute_switch_rollback PASSED                  [ 16%]
tests/test_main.py::test_execute_build PASSED                            [ 18%]
tests/test_main.py::test_execute_build_dry_run_build_and_target_remote PASSED [ 20%]
tests/test_main.py::test_execute_test_flake PASSED                       [ 21%]
tests/test_main.py::test_execute_test_rollback PASSED                    [ 23%]
tests/test_main.py::test_execute_switch_store_path PASSED                [ 25%]
tests/test_main.py::test_execute_switch_store_path_target_host PASSED    [ 26%]
tests/test_models.py::test_build_attr_from_arg PASSED                    [ 28%]
tests/test_models.py::test_build_attr_to_attr PASSED                     [ 30%]
tests/test_models.py::test_flake_parse PASSED                            [ 31%]
tests/test_models.py::test_flake_to_attr PASSED                          [ 33%]
tests/test_models.py::test_flake__str__ PASSED                           [ 35%]
tests/test_models.py::test_flake_resolve_path_if_exists PASSED           [ 36%]
tests/test_models.py::test_flake_from_arg PASSED                         [ 38%]
tests/test_models.py::test_profile_from_arg PASSED                       [ 40%]
tests/test_models.py::test_grouped_nix_args_flake_build_flags PASSED     [ 41%]
tests/test_nix.py::test_build PASSED                                     [ 43%]
tests/test_nix.py::test_build_flake PASSED                               [ 45%]
tests/test_nix.py::test_build_remote PASSED                              [ 46%]
tests/test_nix.py::test_build_remote_flake PASSED                        [ 48%]
tests/test_nix.py::test_copy_closure PASSED                              [ 50%]
tests/test_nix.py::test_edit PASSED                                      [ 51%]
tests/test_nix.py::test_edit_flake PASSED                                [ 53%]
tests/test_nix.py::test_get_build_image_variants PASSED                  [ 55%]
tests/test_nix.py::test_get_build_image_variants_flake PASSED            [ 56%]
tests/test_nix.py::test_get_nixpkgs_rev PASSED                           [ 58%]
tests/test_nix.py::test_get_generations PASSED                           [ 60%]
tests/test_nix.py::test_get_generations_with_profile PASSED              [ 61%]
tests/test_nix.py::test_get_generations_from_nix_env PASSED              [ 63%]
tests/test_nix.py::test_list_generations PASSED                          [ 65%]
tests/test_nix.py::test_diff_closures PASSED                             [ 66%]
tests/test_nix.py::test_repl PASSED                                      [ 68%]
tests/test_nix.py::test_repl_flake PASSED                                [ 70%]
tests/test_nix.py::test_rollback PASSED                                  [ 71%]
tests/test_nix.py::test_rollback_temporary_profile PASSED                [ 73%]
tests/test_nix.py::test_set_profile PASSED                               [ 75%]
tests/test_nix.py::test_switch_to_configuration_without_systemd_run PASSED [ 76%]
tests/test_nix.py::test_switch_to_configuration_with_systemd_run PASSED  [ 78%]
tests/test_nix.py::test_upgrade_channels PASSED                          [ 80%]
tests/test_process.py::test_remote_shell_script PASSED                   [ 81%]
tests/test_process.py::test_run_wrapper PASSED                           [ 83%]
tests/test_process.py::test__kill_long_running_ssh_process PASSED        [ 85%]
tests/test_process.py::test_remote_from_name PASSED                      [ 86%]
tests/test_process.py::test_ssh_host PASSED                              [ 88%]
tests/test_process.py::test_custom_sudo_args PASSED                      [ 90%]
tests/test_services.py::test_reexec PASSED                               [ 91%]
tests/test_services.py::test_reexec_flake PASSED                         [ 93%]
tests/test_services.py::test_reexec_skip_if_already_reexec PASSED        [ 95%]
tests/test_utils.py::test_dict_to_flags PASSED                           [ 96%]
tests/test_utils.py::test_remap_dicts PASSED                             [ 98%]
tests/test_utils.py::test_tabulate PASSED                                [100%]

============================== 60 passed in 0.60s ==============================
Finished executing pytestCheckPhase
Running phase: pytestcachePhase
Running phase: pytestRemoveBytecodePhase
/nix/store/7a51gi6ibvb0k3rl77ms7g3rk4ypr21f-nixos-rebuild-ng-26.05
```
```
$ git log
commit 1a2cead235acd31ea9ac76197d0042d8cea8e47e (HEAD -> master, origin/master)
Merge: c14757a4cef1 6807e69762f9
Author: j-k <dev@j-k.io>
Date:   Mon Apr 20 18:13:49 2026 +0000

    deno: build librusty_v8 from source (#489526)
```
