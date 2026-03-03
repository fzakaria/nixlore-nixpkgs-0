From: "kurogeek" <kurogeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.django-weasyprint
Date: Tue, 03 Mar 2026 04:19:49 +0000
Message-ID: <496082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496082
X-GitHub-Login: kurogeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

nix build -L --show-trace github:nixos/nixpkgs/nixos-unstable#python3Packages.django-weasyprint

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/322199990

### Relevant log output
```console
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
unpacking source archive /nix/store/sms951g5vbr5f8j8l3r0fc05kcjn0ljr-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tox.ini"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
/nix/store/1ka308382jpbyxryikmfn0misl56smr3-python3.14-setuptools-80.10.1/lib/python3.14/site-packages/setuptools/config/_apply_pyprojecttoml.py:82: SetuptoolsDeprecationWarning: `project.license` as a TOML table is deprecated
!!

        ********************************************************************************
        Please use a simple string containing a SPDX expression for `project.license`. You can also use `project.license-files`. (Both options available on setuptools>=77.0.0).

        This deprecation is overdue, please update your project and remove deprecated
        calls to avoid build errors in the future.

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  corresp(dist, value, root_dir)
/nix/store/1ka308382jpbyxryikmfn0misl56smr3-python3.14-setuptools-80.10.1/lib/python3.14/site-packages/setuptools/config/_apply_pyprojecttoml.py:61: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: Apache Software License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  dist._finalize_license_expression()
/nix/store/1ka308382jpbyxryikmfn0misl56smr3-python3.14-setuptools-80.10.1/lib/python3.14/site-packages/setuptools/dist.py:765: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: Apache Software License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
running egg_info
creating src/django_weasyprint.egg-info
writing src/django_weasyprint.egg-info/PKG-INFO
writing dependency_links to src/django_weasyprint.egg-info/dependency_links.txt
writing requirements to src/django_weasyprint.egg-info/requires.txt
writing top-level names to src/django_weasyprint.egg-info/top_level.txt
writing manifest file 'src/django_weasyprint.egg-info/SOURCES.txt'
reading manifest file 'src/django_weasyprint.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
warning: no previously-included files matching '__pycache__' found under directory '*'
warning: no previously-included files matching '*.py[co]' found under directory '*'
adding license file 'LICENSE'
writing manifest file 'src/django_weasyprint.egg-info/SOURCES.txt'
* Building wheel...
/nix/store/1ka308382jpbyxryikmfn0misl56smr3-python3.14-setuptools-80.10.1/lib/python3.14/site-packages/setuptools/config/_apply_pyprojecttoml.py:82: SetuptoolsDeprecationWarning: `project.license` as a TOML table is deprecated
!!

        ********************************************************************************
        Please use a simple string containing a SPDX expression for `project.license`. You can also use `project.license-files`. (Both options available on setuptools>=77.0.0).

        This deprecation is overdue, please update your project and remove deprecated
        calls to avoid build errors in the future.

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  corresp(dist, value, root_dir)
/nix/store/1ka308382jpbyxryikmfn0misl56smr3-python3.14-setuptools-80.10.1/lib/python3.14/site-packages/setuptools/config/_apply_pyprojecttoml.py:61: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: Apache Software License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  dist._finalize_license_expression()
/nix/store/1ka308382jpbyxryikmfn0misl56smr3-python3.14-setuptools-80.10.1/lib/python3.14/site-packages/setuptools/dist.py:765: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: Apache Software License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
running bdist_wheel
running build
running build_py
creating build/lib/django_weasyprint
copying src/django_weasyprint/views.py -> build/lib/django_weasyprint
copying src/django_weasyprint/utils.py -> build/lib/django_weasyprint
copying src/django_weasyprint/models.py -> build/lib/django_weasyprint
copying src/django_weasyprint/__init__.py -> build/lib/django_weasyprint
running egg_info
writing src/django_weasyprint.egg-info/PKG-INFO
writing dependency_links to src/django_weasyprint.egg-info/dependency_links.txt
writing requirements to src/django_weasyprint.egg-info/requires.txt
writing top-level names to src/django_weasyprint.egg-info/top_level.txt
reading manifest file 'src/django_weasyprint.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
warning: no previously-included files matching '__pycache__' found under directory '*'
warning: no previously-included files matching '*.py[co]' found under directory '*'
adding license file 'LICENSE'
writing manifest file 'src/django_weasyprint.egg-info/SOURCES.txt'
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/django_weasyprint
copying build/lib/django_weasyprint/__init__.py -> build/bdist.linux-x86_64/wheel/./django_weasyprint
copying build/lib/django_weasyprint/models.py -> build/bdist.linux-x86_64/wheel/./django_weasyprint
copying build/lib/django_weasyprint/utils.py -> build/bdist.linux-x86_64/wheel/./django_weasyprint
copying build/lib/django_weasyprint/views.py -> build/bdist.linux-x86_64/wheel/./django_weasyprint
running install_egg_info
Copying src/django_weasyprint.egg-info to build/bdist.linux-x86_64/wheel/./django_weasyprint-2.4.0-py3.14.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/django_weasyprint-2.4.0.dist-info/WHEEL
creating '/build/source/dist/.tmp-b20o5j7h/django_weasyprint-2.4.0-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'django_weasyprint/__init__.py'
adding 'django_weasyprint/models.py'
adding 'django_weasyprint/utils.py'
adding 'django_weasyprint/views.py'
adding 'django_weasyprint-2.4.0.dist-info/licenses/LICENSE'
adding 'django_weasyprint-2.4.0.dist-info/METADATA'
adding 'django_weasyprint-2.4.0.dist-info/WHEEL'
adding 'django_weasyprint-2.4.0.dist-info/top_level.txt'
adding 'django_weasyprint-2.4.0.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built django_weasyprint-2.4.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for django_weasyprint-2.4.0-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed django_weasyprint-2.4.0-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/8f8062d2dg8iarpz8graza7jpjz0280g-python3.14-django-weasyprint-2.4.0
checking for references to /build/ in /nix/store/8f8062d2dg8iarpz8graza7jpjz0280g-python3.14-django-weasyprint-2.4.0...
patching script interpreter paths in /nix/store/8f8062d2dg8iarpz8graza7jpjz0280g-python3.14-django-weasyprint-2.4.0
stripping (with command strip and flags -S -p) in  /nix/store/8f8062d2dg8iarpz8graza7jpjz0280g-python3.14-django-weasyprint-2.4.0/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/fjnmvbmwwn2l2kvkacvcj232i8q48ja2-python3.14-django-weasyprint-2.4.0-dist
checking for references to /build/ in /nix/store/fjnmvbmwwn2l2kvkacvcj232i8q48ja2-python3.14-django-weasyprint-2.4.0-dist...
patching script interpreter paths in /nix/store/fjnmvbmwwn2l2kvkacvcj232i8q48ja2-python3.14-django-weasyprint-2.4.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: django_weasyprint
Fontconfig error: Cannot load default config file: No such file: (null)

Fontconfig error: No writable cache directories
        /var/cache/fontconfig
        /homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
        /var/cache/fontconfig
        /homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
        /var/cache/fontconfig
        /homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
        /var/cache/fontconfig
        /homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
        /var/cache/fontconfig
        /homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
        /var/cache/fontconfig
        /homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
        /var/cache/fontconfig
        /homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
        /var/cache/fontconfig
        /homeless-shelter/.cache/fontconfig
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest
============================= test session starts ==============================
platform linux -- Python 3.14.3, pytest-9.0.2, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
collected 9 items                                                              

tests/test_utils.py ......                                               [ 66%]
tests/test_views.py ..F                                                  [100%]

=================================== FAILURES ===================================
_________ WeasyTemplateViewTestCase.test_get_pdf_download_and_options __________

self = <test_views.WeasyTemplateViewTestCase testMethod=test_get_pdf_download_and_options>
mock_open = <MagicMock name='open' id='140737258734320'>

    @mock.patch('weasyprint.open', new_callable=lambda: mock.mock_open(read_data=b''))
    def test_get_pdf_download_and_options(self, mock_open):
>       response = self.client.get('/pdf/download/')
                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

tests/test_views.py:19: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
/nix/store/r4d3md5dy5amicsmaww735pkhq7pmw79-python3.14-django-5.2.11/lib/python3.14/site-packages/django/test/client.py:1124: in get
    response = super().get(
/nix/store/r4d3md5dy5amicsmaww735pkhq7pmw79-python3.14-django-5.2.11/lib/python3.14/site-packages/django/test/client.py:475: in get
    return self.generic(
/nix/store/r4d3md5dy5amicsmaww735pkhq7pmw79-python3.14-django-5.2.11/lib/python3.14/site-packages/django/test/client.py:671: in generic
    return self.request(**r)
           ^^^^^^^^^^^^^^^^^
/nix/store/r4d3md5dy5amicsmaww735pkhq7pmw79-python3.14-django-5.2.11/lib/python3.14/site-packages/django/test/client.py:1087: in request
    self.check_exception(response)
/nix/store/r4d3md5dy5amicsmaww735pkhq7pmw79-python3.14-django-5.2.11/lib/python3.14/site-packages/django/test/client.py:802: in check_exception
    raise exc_value
/nix/store/r4d3md5dy5amicsmaww735pkhq7pmw79-python3.14-django-5.2.11/lib/python3.14/site-packages/django/core/handlers/exception.py:55: in inner
    response = get_response(request)
               ^^^^^^^^^^^^^^^^^^^^^
/nix/store/r4d3md5dy5amicsmaww735pkhq7pmw79-python3.14-django-5.2.11/lib/python3.14/site-packages/django/core/handlers/base.py:220: in _get_response
    response = response.render()
               ^^^^^^^^^^^^^^^^^
/nix/store/r4d3md5dy5amicsmaww735pkhq7pmw79-python3.14-django-5.2.11/lib/python3.14/site-packages/django/template/response.py:114: in render
    self.content = self.rendered_content
                   ^^^^^^^^^^^^^^^^^^^^^
/nix/store/8f8062d2dg8iarpz8graza7jpjz0280g-python3.14-django-weasyprint-2.4.0/lib/python3.14/site-packages/django_weasyprint/views.py:138: in rendered_content
    document = self.get_document()
               ^^^^^^^^^^^^^^^^^^^
/nix/store/8f8062d2dg8iarpz8graza7jpjz0280g-python3.14-django-weasyprint-2.4.0/lib/python3.14/site-packages/django_weasyprint/views.py:125: in get_document
    self.get_css(base_url, url_fetcher, font_config),
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/8f8062d2dg8iarpz8graza7jpjz0280g-python3.14-django-weasyprint-2.4.0/lib/python3.14/site-packages/django_weasyprint/views.py:94: in get_css
    weasyprint.CSS(
/nix/store/jhq4bhrf4934wpgxsa3h4shn4qj8vjmr-python3.14-weasyprint-68.0/lib/python3.14/site-packages/weasyprint/__init__.py:298: in __init__
    with result as (file_obj, base_url, protocol_encoding, mime_type):
         ^^^^^^
/nix/store/8gnchv834z56s561v3sx2h0ra1a2xn46-python3-3.14.3/lib/python3.14/contextlib.py:141: in __enter__
    return next(self.gen)
           ^^^^^^^^^^^^^^
/nix/store/jhq4bhrf4934wpgxsa3h4shn4qj8vjmr-python3.14-weasyprint-68.0/lib/python3.14/site-packages/weasyprint/urls.py:244: in select_source
    with result as result:
         ^^^^^^
/nix/store/8gnchv834z56s561v3sx2h0ra1a2xn46-python3-3.14.3/lib/python3.14/contextlib.py:141: in __enter__
    return next(self.gen)
           ^^^^^^^^^^^^^^
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

guess = None, filename = '/static/css/print.css', url = None, file_obj = None
string = None, base_url = 'http://testserver/'
url_fetcher = <function django_url_fetcher at 0x7ffff30068d0>
check_css_mime_type = False

    @contextlib.contextmanager
    def select_source(guess=None, filename=None, url=None, file_obj=None, string=None,
                      base_url=None, url_fetcher=None, check_css_mime_type=False):
        """If only one input is given, return it.
    
        Yield a file object, the base url, the protocol encoding and the protocol mime-type.
    
        """
        if base_url is not None:
            base_url = ensure_url(base_url)
        if url_fetcher is None:
            url_fetcher = URLFetcher()
    
        selected_params = [
            param for param in (guess, filename, url, file_obj, string) if
            param is not None]
        if len(selected_params) != 1:
            source = ', '.join(selected_params) or 'nothing'
            raise TypeError(f'Expected exactly one source, got {source}')
        elif guess is not None:
            kwargs = {
                'base_url': base_url,
                'url_fetcher': url_fetcher,
                'check_css_mime_type': check_css_mime_type,
            }
            if hasattr(guess, 'read'):
                kwargs['file_obj'] = guess
            elif isinstance(guess, Path):
                kwargs['filename'] = guess
            elif url_is_absolute(guess):
                kwargs['url'] = guess
            else:
                kwargs['filename'] = guess
            result = select_source(**kwargs)
            with result as result:
                yield result
        elif filename is not None:
            if base_url is None:
                base_url = path2url(filename)
>           with open(filename, 'rb') as file_obj:
                 ^^^^^^^^^^^^^^^^^^^^
E           FileNotFoundError: [Errno 2] No such file or directory: '/static/css/print.css'

/nix/store/jhq4bhrf4934wpgxsa3h4shn4qj8vjmr-python3.14-weasyprint-68.0/lib/python3.14/site-packages/weasyprint/urls.py:249: FileNotFoundError
----------------------------- Captured stderr call -----------------------------
Fontconfig error: Cannot load default config file: No such file: (null)

Fontconfig error: No writable cache directories
        /var/cache/fontconfig
        /homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
        /var/cache/fontconfig
        /homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
        /var/cache/fontconfig
        /homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
        /var/cache/fontconfig
        /homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
        /var/cache/fontconfig
        /homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
        /var/cache/fontconfig
        /homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
        /var/cache/fontconfig
        /homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
        /var/cache/fontconfig
        /homeless-shelter/.cache/fontconfig
ERROR:django.request:Internal Server Error: /pdf/download/
Traceback (most recent call last):
  File "/nix/store/r4d3md5dy5amicsmaww735pkhq7pmw79-python3.14-django-5.2.11/lib/python3.14/site-packages/django/core/handlers/exception.py", line 55, in inner
    response = get_response(request)
  File "/nix/store/r4d3md5dy5amicsmaww735pkhq7pmw79-python3.14-django-5.2.11/lib/python3.14/site-packages/django/core/handlers/base.py", line 220, in _get_response
    response = response.render()
  File "/nix/store/r4d3md5dy5amicsmaww735pkhq7pmw79-python3.14-django-5.2.11/lib/python3.14/site-packages/django/template/response.py", line 114, in render
    self.content = self.rendered_content
                   ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/8f8062d2dg8iarpz8graza7jpjz0280g-python3.14-django-weasyprint-2.4.0/lib/python3.14/site-packages/django_weasyprint/views.py", line 138, in rendered_content
    document = self.get_document()
  File "/nix/store/8f8062d2dg8iarpz8graza7jpjz0280g-python3.14-django-weasyprint-2.4.0/lib/python3.14/site-packages/django_weasyprint/views.py", line 125, in get_document
    self.get_css(base_url, url_fetcher, font_config),
    ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/8f8062d2dg8iarpz8graza7jpjz0280g-python3.14-django-weasyprint-2.4.0/lib/python3.14/site-packages/django_weasyprint/views.py", line 94, in get_css
    weasyprint.CSS(
    ~~~~~~~~~~~~~~^
        value,
        ^^^^^^
    ...<2 lines>...
        font_config=font_config,
        ^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/jhq4bhrf4934wpgxsa3h4shn4qj8vjmr-python3.14-weasyprint-68.0/lib/python3.14/site-packages/weasyprint/__init__.py", line 298, in __init__
    with result as (file_obj, base_url, protocol_encoding, mime_type):
         ^^^^^^
  File "/nix/store/8gnchv834z56s561v3sx2h0ra1a2xn46-python3-3.14.3/lib/python3.14/contextlib.py", line 141, in __enter__
    return next(self.gen)
  File "/nix/store/jhq4bhrf4934wpgxsa3h4shn4qj8vjmr-python3.14-weasyprint-68.0/lib/python3.14/site-packages/weasyprint/urls.py", line 244, in select_source
    with result as result:
         ^^^^^^
  File "/nix/store/8gnchv834z56s561v3sx2h0ra1a2xn46-python3-3.14.3/lib/python3.14/contextlib.py", line 141, in __enter__
    return next(self.gen)
  File "/nix/store/jhq4bhrf4934wpgxsa3h4shn4qj8vjmr-python3.14-weasyprint-68.0/lib/python3.14/site-packages/weasyprint/urls.py", line 249, in select_source
    with open(filename, 'rb') as file_obj:
         ~~~~^^^^^^^^^^^^^^^^
FileNotFoundError: [Errno 2] No such file or directory: '/static/css/print.css'
------------------------------ Captured log call -------------------------------
ERROR    django.request:log.py:253 Internal Server Error: /pdf/download/
Traceback (most recent call last):
  File "/nix/store/r4d3md5dy5amicsmaww735pkhq7pmw79-python3.14-django-5.2.11/lib/python3.14/site-packages/django/core/handlers/exception.py", line 55, in inner
    response = get_response(request)
  File "/nix/store/r4d3md5dy5amicsmaww735pkhq7pmw79-python3.14-django-5.2.11/lib/python3.14/site-packages/django/core/handlers/base.py", line 220, in _get_response
    response = response.render()
  File "/nix/store/r4d3md5dy5amicsmaww735pkhq7pmw79-python3.14-django-5.2.11/lib/python3.14/site-packages/django/template/response.py", line 114, in render
    self.content = self.rendered_content
                   ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/8f8062d2dg8iarpz8graza7jpjz0280g-python3.14-django-weasyprint-2.4.0/lib/python3.14/site-packages/django_weasyprint/views.py", line 138, in rendered_content
    document = self.get_document()
  File "/nix/store/8f8062d2dg8iarpz8graza7jpjz0280g-python3.14-django-weasyprint-2.4.0/lib/python3.14/site-packages/django_weasyprint/views.py", line 125, in get_document
    self.get_css(base_url, url_fetcher, font_config),
    ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/8f8062d2dg8iarpz8graza7jpjz0280g-python3.14-django-weasyprint-2.4.0/lib/python3.14/site-packages/django_weasyprint/views.py", line 94, in get_css
    weasyprint.CSS(
    ~~~~~~~~~~~~~~^
        value,
        ^^^^^^
    ...<2 lines>...
        font_config=font_config,
        ^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/jhq4bhrf4934wpgxsa3h4shn4qj8vjmr-python3.14-weasyprint-68.0/lib/python3.14/site-packages/weasyprint/__init__.py", line 298, in __init__
    with result as (file_obj, base_url, protocol_encoding, mime_type):
         ^^^^^^
  File "/nix/store/8gnchv834z56s561v3sx2h0ra1a2xn46-python3-3.14.3/lib/python3.14/contextlib.py", line 141, in __enter__
    return next(self.gen)
  File "/nix/store/jhq4bhrf4934wpgxsa3h4shn4qj8vjmr-python3.14-weasyprint-68.0/lib/python3.14/site-packages/weasyprint/urls.py", line 244, in select_source
    with result as result:
         ^^^^^^
  File "/nix/store/8gnchv834z56s561v3sx2h0ra1a2xn46-python3-3.14.3/lib/python3.14/contextlib.py", line 141, in __enter__
    return next(self.gen)
  File "/nix/store/jhq4bhrf4934wpgxsa3h4shn4qj8vjmr-python3.14-weasyprint-68.0/lib/python3.14/site-packages/weasyprint/urls.py", line 249, in select_source
    with open(filename, 'rb') as file_obj:
         ~~~~^^^^^^^^^^^^^^^^
FileNotFoundError: [Errno 2] No such file or directory: '/static/css/print.css'
=========================== short test summary info ============================
FAILED tests/test_views.py::WeasyTemplateViewTestCase::test_get_pdf_download_and_options - FileNotFoundError: [Errno 2] No such file or directory: '/static/css/print....
========================= 1 failed, 8 passed in 0.23s ==========================
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.7, NixOS, 26.05 (Yarara), 26.05.20260202.4747257`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.33.1+1`
 - channels(root): `"nixos-23.05, nixos-hardware"`
 - nixpkgs: `/nix/store/ngdfag0pfs1h54pbjs9ywah4zhqsphf1-source`

### Notify maintainers

@hoh (Maintainer)

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/496082
