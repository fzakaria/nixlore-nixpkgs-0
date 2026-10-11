From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: sphinx
Date: Sun, 11 Oct 2026 18:58:50 +0000
Message-ID: <572919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/572919
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

use latest 26.11 staging

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: Cannot build '/nix/store/ijfdqwndhcd7d5l56k46nbjs2rngkq5q-python3.14-sphinx-9.1.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/ippl0ani07mfh57y31dazr688msf9a2n-python3.14-sphinx-9.1.0-dist
         /nix/store/x4dcy3hlr03fx36c68mn3zv9jw5gmb04-python3.14-sphinx-9.1.0
       Last 331 log lines:
       > Sourcing python-remove-tests-dir-hook
       > Sourcing python-catch-conflicts-hook.sh
       > Sourcing python-remove-bin-bytecode-hook.sh
       > Sourcing pypa-build-hook
       > Using pypaBuildPhase
       > Sourcing python-runtime-deps-check-hook
       > Using pythonRuntimeDepsCheckHook
       > Sourcing pypa-install-hook
       > Using pypaInstallPhase
       > Sourcing python-imports-check-hook.sh
       > Using pythonImportsCheckPhase
       > Sourcing python-metadata-check-hook.sh
       > Using pythonMetadataCheckPhase
       > Sourcing python-namespaces-hook
       > Sourcing python-catch-conflicts-hook.sh
       > Sourcing pytest-check-hook
       > Using pytestCheckPhase
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/nvslvzsssifwgicb5m4cf9fl4385dlm4-source
       > source root is source
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/uv.lock"
       > Running phase: patchPhase
       > applying patch /nix/store/sgvgn5jhx861b8i4m37l62izy078q7hk-fix-test-stemmer.patch
       > patching file tests/roots/test-search/index.rst
       > patching file tests/test_search.py
       > applying patch /nix/store/4d6hjaip8m1d77n3czy5dq188zldy397-pygments-2.21.0-compat.patch
       > patching file tests/test_builders/test_build_html_code.py
       > patching file tests/test_extensions/test_ext_viewcode.py
       > patching file tests/test_highlighting.py
       > patching file tests/test_intl/test_intl.py
       > patching file tests/test_extensions/test_ext_viewcode.py
       > patching file tests/test_builders/test_build_html_code.py
       > patching file tests/test_extensions/test_ext_viewcode.py
       > patching file tests/test_highlighting.py
       > patching file tests/test_intl/test_intl.py
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Executing pypaBuildPhase
       > Creating a wheel...
       > pypa build flags: --no-isolation --outdir dist/ --wheel
       > * Getting build dependencies for wheel...
       > * Building wheel...
       > Successfully built sphinx-9.1.0-py3-none-any.whl
       > Finished creating a wheel...
       > /build/source/dist /build/source
       > Unpacking to: unpacked/sphinx-9.1.0...OK
       > Repacking wheel as ./sphinx-9.1.0-py3-none-any.whl...OK
       > /build/source
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for sphinx-9.1.0-py3-none-any.whl
       > Finished executing pythonRuntimeDepsCheck
       > Running phase: installPhase
       > Executing pypaInstallPhase
       > Successfully installed sphinx-9.1.0-py3-none-any.whl
       > Finished executing pypaInstallPhase
       > Running phase: pythonOutputDistPhase
       > Executing pythonOutputDistPhase
       > Finished executing pythonOutputDistPhase
       > Running phase: fixupPhase
       > shrinking RPATHs of ELF executables and libraries in /nix/store/ippl0ani07mfh57y31dazr688msf9a2n-python3.14-sphinx-9.1.0-dist
       > checking for references to /build/ in /nix/store/ippl0ani07mfh57y31dazr688msf9a2n-python3.14-sphinx-9.1.0-dist...
       > patching script interpreter paths in /nix/store/ippl0ani07mfh57y31dazr688msf9a2n-python3.14-sphinx-9.1.0-dist
       > shrinking RPATHs of ELF executables and libraries in /nix/store/x4dcy3hlr03fx36c68mn3zv9jw5gmb04-python3.14-sphinx-9.1.0
       > checking for references to /build/ in /nix/store/x4dcy3hlr03fx36c68mn3zv9jw5gmb04-python3.14-sphinx-9.1.0...
       > patching script interpreter paths in /nix/store/x4dcy3hlr03fx36c68mn3zv9jw5gmb04-python3.14-sphinx-9.1.0
       > stripping (with command strip and flags -S -p) in /nix/store/x4dcy3hlr03fx36c68mn3zv9jw5gmb04-python3.14-sphinx-9.1.0/lib /nix/store/x4dcy3hlr03fx36c68mn3zv9jw5gmb04-python3.14-sphinx-9.1.0/bin
       > Rewriting #!/nix/store/410xy0gwcfjna83v56i899fqcxb9hm2m-python3-3.14.8/bin/python3.14 to #!/nix/store/410xy0gwcfjna83v56i899fqcxb9hm2m-python3-3.14.8
       > wrapping `/nix/store/x4dcy3hlr03fx36c68mn3zv9jw5gmb04-python3.14-sphinx-9.1.0/bin/sphinx-quickstart'...
       > Rewriting #!/nix/store/410xy0gwcfjna83v56i899fqcxb9hm2m-python3-3.14.8/bin/python3.14 to #!/nix/store/410xy0gwcfjna83v56i899fqcxb9hm2m-python3-3.14.8
       > wrapping `/nix/store/x4dcy3hlr03fx36c68mn3zv9jw5gmb04-python3.14-sphinx-9.1.0/bin/sphinx-build'...
       > Rewriting #!/nix/store/410xy0gwcfjna83v56i899fqcxb9hm2m-python3-3.14.8/bin/python3.14 to #!/nix/store/410xy0gwcfjna83v56i899fqcxb9hm2m-python3-3.14.8
       > wrapping `/nix/store/x4dcy3hlr03fx36c68mn3zv9jw5gmb04-python3.14-sphinx-9.1.0/bin/sphinx-apidoc'...
       > Rewriting #!/nix/store/410xy0gwcfjna83v56i899fqcxb9hm2m-python3-3.14.8/bin/python3.14 to #!/nix/store/410xy0gwcfjna83v56i899fqcxb9hm2m-python3-3.14.8
       > wrapping `/nix/store/x4dcy3hlr03fx36c68mn3zv9jw5gmb04-python3.14-sphinx-9.1.0/bin/sphinx-autogen'...
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > Running phase: installCheckPhase
       > no Makefile or custom installCheckPhase, doing nothing
       > Running phase: pythonCatchConflictsPhase
       > Running phase: pythonRemoveBinBytecodePhase
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Running phase: pythonMetadataCheckPhase
       > Executing pythonMetadataCheckPhase
       > Running phase: pytestCheckPhase
       > Executing pytestCheckPhase
       > pytest flags: -m pytest -k not\ \(test_latex_images\)\ and\ not\ \(test_defaults\)\ and\ not\ \(test_check_link_response_only\)\ and\ not\ \(test_anchors_ignored_for_url\)\ and\ not\ \(test_autodoc_default_options\)\ and\ not\ \(test_too_many_requests_retry_after_int_delay\)\ and\ not\ \(test_domain_cpp_build_semicolon\)\ and\ not\ \(test_class_alias\)\ and\ not\ \(test_class_alias_having_doccomment\)\ and\ not\ \(test_class_alias_for_imported_object_having_doccomment\)\ and\ not\ \(test_decorators\)\ and\ not\ \(test_xml_warnings\)\ and\ not\ \(test_document_toc_only\)\ and\ not\ \(test_gettext_literalblock_additional\)\ and\ not\ \(test_copy_images\)\ and\ not\ \(test_import_native_module_stubs\)\ and\ not\ \(test_literalinclude_namedlink_latex\)\ and\ not\ \(test_literalinclude_caption_latex\)\ and\ not\ \(test_load_mappings_cache\)\ and\ not\ \(test_load_mappings_cache_update\)\ and\ not\ \(test_load_mappings_cache_revert_update\)\ and\ not\ \(test_cfunction\)\ and\ not\ \(test_autodoc_special_members\)\ and\ not\ \(test_is_invalid_builtin_class\)\ and\ not\ \(test_autosummary_generate_content_for_module_imported_members\) --numprocesses=4
       > ============================= test session starts ==============================
       > platform linux -- Python 3.14.8, pytest-9.1.1, pluggy-1.6.0
       > libraries: Sphinx-9.1.0, docutils-0.23
       > GIL enabled?: True
       > test roots directory: /build/source/tests/roots
       > base tmp_path: /build/pytest-of-nixbld/pytest-0
       > rootdir: /build/source
       > configfile: .pytest.toml
       > testpaths: tests
       > plugins: xdist-3.8.0
       > 4 workers [2387 items] 
       > ........................................................................ [  3%]
       > ........................................................................ [  6%]
       > ........................................................................ [  9%]
       > ........................................................................ [ 12%]
       > ..........s................................................sssssssss.... [ 15%]
       > .............s.......................................................... [ 18%]
       > ..........................................................s............. [ 21%]
       > ........................................................................ [ 24%]
       > s....................................................................... [ 27%]
       > .............................s.......................................... [ 30%]
       > ........................................................................ [ 33%]
       > ........................................................................ [ 36%]
       > ..............................................................s..s...... [ 39%]
       > ...ss..............................ss..s................................ [ 42%]
       > ........................................................................ [ 45%]
       > ........................................................................ [ 48%]
       > ........................................................................ [ 51%]
       > ........................................................................ [ 54%]
       > ........................................................................ [ 57%]
       > ........................................................................ [ 60%]
       > ..........E.............s............................................... [ 63%]
       > ........................................................................ [ 66%]
       > .......................................................ss.s............. [ 69%]
       > ..........................................................s............. [ 72%]
       > ........................................................................ [ 75%]
       > ........................................................................ [ 78%]
       > .................................s.s..ss........s.ss.ss................. [ 81%]
       > ........................................................................ [ 84%]
       > ........................................................................ [ 87%]
       > ........................................................................ [ 90%]
       > ........................................................................ [ 93%]
       > ........................................................................ [ 96%]
       > .......................................................................s [ 99%]
       > ...........                                                              [100%]
       > ==================================== ERRORS ====================================
       > ________________ ERROR at setup of test_autodoc_typehints_both _________________
       > [gw3] linux -- Python 3.14.8 /nix/store/410xy0gwcfjna83v56i899fqcxb9hm2m-python3-3.14.8/bin/python3.14
       >
       > request = <SubRequest 'app_params' for <Function test_autodoc_typehints_both>>
       > test_params = {'shared_result': None}
       > shared_result = <sphinx.testing.fixtures.SharedResult object at 0x7fffee40ce10>
       > sphinx_test_tempdir = PosixPath('/build/pytest-of-nixbld/pytest-0/popen-gw3')
       > rootdir = PosixPath('/build/source/tests/roots')
       >
       >     @pytest.fixture
       >     def app_params(
       >         request: Any,
       >         test_params: dict[str, Any],
       >         shared_result: SharedResult,
       >         sphinx_test_tempdir: Path,
       >         rootdir: Path | None,
       >     ) -> _app_params:
       >         """Parameters that are specified by 'pytest.mark.sphinx' for
       >         sphinx.application.Sphinx initialization
       >         """
       >         # ##### process pytest.mark.sphinx
       >     
       >         pargs: dict[int, Any] = {}
       >         kwargs: dict[str, Any] = {}
       >     
       >         # to avoid stacking positional args
       >         for info in reversed(list(request.node.iter_markers('sphinx'))):
       >             pargs |= dict(enumerate(info.args))
       >             kwargs.update(info.kwargs)
       >     
       >         args = [pargs[i] for i in sorted(pargs.keys())]
       >     
       >         # ##### process pytest.mark.test_params
       >         if test_params['shared_result']:
       >             if 'srcdir' in kwargs:
       >                 msg = 'You can not specify shared_result and srcdir in same time.'
       >                 pytest.fail(msg)
       >             kwargs['srcdir'] = test_params['shared_result']
       >             restore = shared_result.restore(test_params['shared_result'])
       >             kwargs.update(restore)
       >     
       >         # ##### prepare Application params
       >     
       >         test_root = kwargs.pop('testroot', 'root')
       >         kwargs['srcdir'] = srcdir = sphinx_test_tempdir / kwargs.get('srcdir', test_root)
       >         copy_test_root = not {'srcdir', 'copy_test_root'}.isdisjoint(kwargs)
       >     
       >         # special support for sphinx/tests
       >         if rootdir is not None:
       >             test_root_path = rootdir / f'test-{test_root}'
       >             if copy_test_root:
       >                 if test_root_path.is_dir():
       > >                   shutil.copytree(test_root_path, srcdir, dirs_exist_ok=True)
       >
       > sphinx/testing/fixtures.py:114:
       > _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
       > /nix/store/410xy0gwcfjna83v56i899fqcxb9hm2m-python3-3.14.8/lib/python3.14/shutil.py:654: in copytree
       >     return _copytree(entries=entries, src=src, dst=dst, symlinks=symlinks,
       > _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
       >
       > entries = [<DirEntry 'autodoc_dummy_bar.py'>, <DirEntry 'target'>, <DirEntry 'index.rst'>, <DirEntry 'conf.py'>, <DirEntry 'autodoc_dummy_module.py'>, <DirEntry 'bug2437'>, ...]
       > src = PosixPath('/build/source/tests/roots/test-ext-autodoc')
       > dst = PosixPath('/build/pytest-of-nixbld/pytest-0/popen-gw3/ext-autodoc')
       > symlinks = False, ignore = None
       > copy_function = <function copy2 at 0x7ffff5dd2c40>
       > ignore_dangling_symlinks = False, dirs_exist_ok = True
       >
       >     def _copytree(entries, src, dst, symlinks, ignore, copy_function,
       >                   ignore_dangling_symlinks, dirs_exist_ok=False):
       >         if ignore is not None:
       >             ignored_names = ignore(os.fspath(src), [x.name for x in entries])
       >         else:
       >             ignored_names = ()
       >     
       >         os.makedirs(dst, exist_ok=dirs_exist_ok)
       >         errors = []
       >         use_srcentry = copy_function is copy2 or copy_function is copy
       >     
       >         for srcentry in entries:
       >             if srcentry.name in ignored_names:
       >                 continue
       >             srcname = os.path.join(src, srcentry.name)
       >             dstname = os.path.join(dst, srcentry.name)
       >             srcobj = srcentry if use_srcentry else srcname
       >             try:
       >                 is_symlink = srcentry.is_symlink()
       >                 if is_symlink and os.name == 'nt':
       >                     # Special check for directory junctions, which appear as
       >                     # symlinks but we want to recurse.
       >                     lstat = srcentry.stat(follow_symlinks=False)
       >                     if lstat.st_reparse_tag == stat.IO_REPARSE_TAG_MOUNT_POINT:
       >                         is_symlink = False
       >                 if is_symlink:
       >                     linkto = os.readlink(srcname)
       >                     if symlinks:
       >                         # We can't just leave it to `copy_function` because legacy
       >                         # code with a custom `copy_function` may rely on copytree
       >                         # doing the right thing.
       >                         os.symlink(linkto, dstname)
       >                         copystat(srcobj, dstname, follow_symlinks=not symlinks)
       >                     else:
       >                         # ignore dangling symlink if the flag is on
       >                         if not os.path.exists(linkto) and ignore_dangling_symlinks:
       >                             continue
       >                         # otherwise let the copy occur. copy2 will raise an error
       >                         if srcentry.is_dir():
       >                             copytree(srcobj, dstname, symlinks, ignore,
       >                                      copy_function, ignore_dangling_symlinks,
       >                                      dirs_exist_ok)
       >                         else:
       >                             copy_function(srcobj, dstname)
       >                 elif srcentry.is_dir():
       >                     copytree(srcobj, dstname, symlinks, ignore, copy_function,
       >                              ignore_dangling_symlinks, dirs_exist_ok)
       >                 else:
       >                     # Will raise a SpecialFileError for unsupported file types
       >                     copy_function(srcobj, dstname)
       >             # catch the Error from the recursive copytree so that we can
       >             # continue with other files
       >             except Error as err:
       >                 errors.extend(err.args[0])
       >             except OSError as why:
       >                 errors.append((srcname, dstname, str(why)))
       >         try:
       >             copystat(src, dst)
       >         except OSError as why:
       >             # Copying file access times may fail on Windows
       >             if getattr(why, 'winerror', None) is None:
       >                 errors.append((src, dst, str(why)))
       >         if errors:
       > >           raise Error(errors)
       > E           shutil.Error: [('/build/source/tests/roots/test-ext-autodoc/circular_import/__pycache__/b.cpython-314.pyc.140737159206720', '/build/pytest-of-nixbld/pytest-0/popen-gw3/ext-autodoc/circular_import/__pycache__/b.cpython-314.pyc.140737159206720', "[Errno 2] No such file or directory: '/build/source/tests/roots/test-ext-autodoc/circular_import/__pycache__/b.cpython-314.pyc.140737159206720'")]
       >
       > /nix/store/410xy0gwcfjna83v56i899fqcxb9hm2m-python3-3.14.8/lib/python3.14/shutil.py:608: Error
       > =============================== warnings summary ===============================
       > tests/test_builders/test_build_html.py::test_html_parallel
       > tests/test_builders/test_build_html.py::test_html_parallel
       > tests/test_builders/test_build_html.py::test_html_parallel
       > tests/test_builders/test_build_html.py::test_html_parallel
       > tests/test_builders/test_build_html.py::test_html_parallel
       >   /nix/store/410xy0gwcfjna83v56i899fqcxb9hm2m-python3-3.14.8/lib/python3.14/multiprocessing/popen_fork.py:76: DeprecationWarning: This process (pid=1521) is multi-threaded, use of fork() may lead to deadlocks in the child.
       >     self.pid = os.fork()
       >
       > tests/test_ext_napoleon/test_ext_napoleon_docstring.py: 22 warnings
       >   /build/source/sphinx/ext/napoleon/docstring.py:361: RemovedInSphinx11Warning: The mapping interface for autodoc options objects is deprecated, and will be removed in Sphinx 11. Use attribute access instead.
       >     if options:
       >
       > tests/test_search.py::test_parallel
       > tests/test_search.py::test_parallel
       > tests/test_search.py::test_parallel
       > tests/test_search.py::test_parallel
       > tests/test_search.py::test_parallel
       > tests/test_search.py::test_parallel
       > tests/test_search.py::test_parallel
       >   /nix/store/410xy0gwcfjna83v56i899fqcxb9hm2m-python3-3.14.8/lib/python3.14/multiprocessing/popen_fork.py:76: DeprecationWarning: This process (pid=1530) is multi-threaded, use of fork() may lead to deadlocks in the child.
       >     self.pid = os.fork()
       >
       > tests/test_util/test_util_logging.py::test_logging_in_ParallelTasks
       >   /nix/store/410xy0gwcfjna83v56i899fqcxb9hm2m-python3-3.14.8/lib/python3.14/multiprocessing/popen_fork.py:76: DeprecationWarning: This process (pid=1527) is multi-threaded, use of fork() may lead to deadlocks in the child.
       >     self.pid = os.fork()
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > SKIPPED [1] tests/test_builders/test_build_epub.py:496: Skipped because DO_EPUBCHECK is not set
       > SKIPPED [6] tests/test_builders/test_build_latex.py:141: not running latex, the required styles do not seem to be installed
       > SKIPPED [3] tests/test_builders/test_build_latex.py:195: not running latex, the required styles do not seem to be installed
       > SKIPPED [1] tests/test_builders/test_build_gettext.py:91: Skipped
       > SKIPPED [1] tests/test_builders/test_build_texinfo.py:39: <Skipped instance>
       > SKIPPED [1] tests/test_builders/test_build_latex.py:1593: not running latex, the required styles do not seem to be installed
       > SKIPPED [1] tests/test_builders/test_build_latex.py:2032: not running latex, the required styles do not seem to be installed
       > SKIPPED [1] tests/test_directives/test_directives_no_typesetting.py:138: c:function does not support :no-index: option
       > SKIPPED [1] tests/test_directives/test_directives_no_typesetting.py:138: cpp:function does not support :no-index: option
       > SKIPPED [1] tests/test_directives/test_directives_no_typesetting.py:160: c:function does not support :no-index: option
       > SKIPPED [1] tests/test_directives/test_directives_no_typesetting.py:160: cpp:function does not support :no-index: option
       > SKIPPED [1] tests/test_directives/test_directives_no_typesetting.py:189: rst:directive does not support :no-index-entry: option
       > SKIPPED [1] tests/test_directives/test_directives_no_typesetting.py:189: cmdoption does not support :no-index-entry: option
       > SKIPPED [1] tests/test_directives/test_directives_no_typesetting.py:189: envvar does not support :no-index-entry: option
       > SKIPPED [1] tests/test_ext_autodoc/test_ext_autodoc.py:2642: cython is not installed
       > SKIPPED [1] tests/test_extensions/test_ext_math.py:35: Requires dvipng" binary
       > SKIPPED [1] tests/test_extensions/test_ext_math.py:62: Requires dvisvgm" binary
       > SKIPPED [1] tests/test_extensions/test_ext_math.py:89: Requires dvisvgm" binary
       > SKIPPED [1] tests/test_ext_imgconverter/test_ext_imgconverter.py:32: image_converter "convert" is not available
       > SKIPPED [1] tests/test_extensions/test_ext_graphviz.py:17: graphviz "dot" is not available
       > SKIPPED [1] tests/test_extensions/test_ext_graphviz.py:57: graphviz "dot" is not available
       > SKIPPED [1] tests/test_extensions/test_ext_graphviz.py:128: graphviz "dot" is not available
       > SKIPPED [1] tests/test_extensions/test_ext_graphviz.py:156: graphviz "dot" is not available
       > SKIPPED [1] tests/test_extensions/test_ext_inheritance_diagram.py:25: graphviz "dot" is not available
       > SKIPPED [1] tests/test_extensions/test_ext_inheritance_diagram.py:164: graphviz "dot" is not available
       > SKIPPED [1] tests/test_extensions/test_ext_inheritance_diagram.py:214: graphviz "dot" is not available
       > SKIPPED [1] tests/test_extensions/test_ext_inheritance_diagram.py:273: graphviz "dot" is not available
       > SKIPPED [1] tests/test_extensions/test_ext_inheritance_diagram.py:288: graphviz "dot" is not available
       > SKIPPED [1] tests/test_util/test_util_i18n.py:102: Local time zone is GMT
       > ERROR tests/test_ext_autodoc/test_ext_autodoc_typehints.py::test_autodoc_typehints_both - shutil.Error: [('/build/source/tests/roots/test-ext-autodoc/circular_import...
       > =========== 2350 passed, 36 skipped, 35 warnings, 1 error in 50.75s ============
       For full logs, run:
         nix log /nix/store/ijfdqwndhcd7d5l56k46nbjs2rngkq5q-python3.14-sphinx-9.1.0.drv
```
### Additional context

_No response_

### System metadata

nix (Nix) 2.34.8

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/572919
