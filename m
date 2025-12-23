From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.z3c-checkversions: update src.pname
Date: Tue, 23 Dec 2025 04:03:36 +0000
Message-ID: <473485.c3685008242@nixpkgs.nixlore.dev>
In-Reply-To: <473485@nixpkgs.nixlore.dev>
References: <473485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473485#issuecomment-3685008242
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification FAILED

- PR: #473485
- Attribute: `python311Packages.z3c-checkversions`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).python311Packages.z3c-checkversions.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/9j977ng8dmwx8c5nawshf0zzb3js0rjg-z3c_checkversions-3.0.tar.gz.drv
building '/nix/store/9j977ng8dmwx8c5nawshf0zzb3js0rjg-z3c_checkversions-3.0.tar.gz.drv'...
z3c_checkversions> structuredAttrs is enabled
z3c_checkversions> 
z3c_checkversions> trying https://files.pythonhosted.org/packages/source/z/z3c_checkversions/z3c_checkversions-3.0.tar.gz
z3c_checkversions>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
z3c_checkversions>                                  Dload  Upload   Total   Spent    Left  Speed
z3c_checkversions>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
z3c_checkversions> 100 16513 100 16513   0     0 100722     0  --:--:-- --:--:-- --:--:-- 100722

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).python311Packages.z3c-checkversions'`
- **Status**: Exit Code: 1

Package Build Logs (Last 100 lines)
```
...
python3.11-z3c-checkversions> copying build/lib/z3c/checkversions/testindex2/zope.component/index.html -> build/bdist.linux-x86_64/wheel/./z3c/checkversions/testindex2/zope.component
python3.11-z3c-checkversions> creating build/bdist.linux-x86_64/wheel/z3c/checkversions/testindex2/zope.interface
python3.11-z3c-checkversions> copying build/lib/z3c/checkversions/testindex2/zope.interface/index.html -> build/bdist.linux-x86_64/wheel/./z3c/checkversions/testindex2/zope.interface
python3.11-z3c-checkversions> running install_egg_info
python3.11-z3c-checkversions> Copying src/z3c.checkversions.egg-info to build/bdist.linux-x86_64/wheel/./z3c.checkversions-3.0-py3.11.egg-info
python3.11-z3c-checkversions> running install_scripts
python3.11-z3c-checkversions> creating build/bdist.linux-x86_64/wheel/z3c_checkversions-3.0.dist-info/WHEEL
python3.11-z3c-checkversions> creating 'dist/z3c_checkversions-3.0-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
python3.11-z3c-checkversions> adding 'z3c/checkversions/README.txt'
python3.11-z3c-checkversions> adding 'z3c/checkversions/__init__.py'
python3.11-z3c-checkversions> adding 'z3c/checkversions/base.py'
python3.11-z3c-checkversions> adding 'z3c/checkversions/buildout.py'
python3.11-z3c-checkversions> adding 'z3c/checkversions/buildout.txt'
python3.11-z3c-checkversions> adding 'z3c/checkversions/installed.py'
python3.11-z3c-checkversions> adding 'z3c/checkversions/installed.txt'
python3.11-z3c-checkversions> adding 'z3c/checkversions/main.py'
python3.11-z3c-checkversions> adding 'z3c/checkversions/tests.py'
python3.11-z3c-checkversions> adding 'z3c/checkversions/testindex/zope.component/index.html'
python3.11-z3c-checkversions> adding 'z3c/checkversions/testindex/zope.interface/index.html'
python3.11-z3c-checkversions> adding 'z3c/checkversions/testindex2/zope.component/index.html'
python3.11-z3c-checkversions> adding 'z3c/checkversions/testindex2/zope.interface/index.html'
python3.11-z3c-checkversions> adding 'z3c_checkversions-3.0.dist-info/licenses/LICENSE.rst'
python3.11-z3c-checkversions> adding 'z3c_checkversions-3.0.dist-info/METADATA'
python3.11-z3c-checkversions> adding 'z3c_checkversions-3.0.dist-info/WHEEL'
python3.11-z3c-checkversions> adding 'z3c_checkversions-3.0.dist-info/entry_points.txt'
python3.11-z3c-checkversions> adding 'z3c_checkversions-3.0.dist-info/top_level.txt'
python3.11-z3c-checkversions> adding 'z3c_checkversions-3.0.dist-info/RECORD'
python3.11-z3c-checkversions> removing build/bdist.linux-x86_64/wheel
python3.11-z3c-checkversions> Finished executing setuptoolsBuildPhase
python3.11-z3c-checkversions> Running phase: installPhase
python3.11-z3c-checkversions> Executing pypaInstallPhase
python3.11-z3c-checkversions> Successfully installed z3c_checkversions-3.0-py3-none-any.whl
python3.11-z3c-checkversions> Finished executing pypaInstallPhase
python3.11-z3c-checkversions> Running phase: pythonOutputDistPhase
python3.11-z3c-checkversions> Executing pythonOutputDistPhase
python3.11-z3c-checkversions> Finished executing pythonOutputDistPhase
python3.11-z3c-checkversions> Running phase: fixupPhase
python3.11-z3c-checkversions> shrinking RPATHs of ELF executables and libraries in /nix/store/phbbkzp9p6n0pp52wn9rvkvfvgi4bidj-python3.11-z3c-checkversions-3.0
python3.11-z3c-checkversions> checking for references to /build/ in /nix/store/phbbkzp9p6n0pp52wn9rvkvfvgi4bidj-python3.11-z3c-checkversions-3.0...
python3.11-z3c-checkversions> patching script interpreter paths in /nix/store/phbbkzp9p6n0pp52wn9rvkvfvgi4bidj-python3.11-z3c-checkversions-3.0
python3.11-z3c-checkversions> stripping (with command strip and flags -S -p) in  /nix/store/phbbkzp9p6n0pp52wn9rvkvfvgi4bidj-python3.11-z3c-checkversions-3.0/lib /nix/store/phbbkzp9p6n0pp52wn9rvkvfvgi4bidj-python3.11-z3c-checkversions-3.0/bin
python3.11-z3c-checkversions> shrinking RPATHs of ELF executables and libraries in /nix/store/mkbbfg8wv4sljpkpq66z7mdsmfkkxan8-python3.11-z3c-checkversions-3.0-dist
python3.11-z3c-checkversions> checking for references to /build/ in /nix/store/mkbbfg8wv4sljpkpq66z7mdsmfkkxan8-python3.11-z3c-checkversions-3.0-dist...
python3.11-z3c-checkversions> patching script interpreter paths in /nix/store/mkbbfg8wv4sljpkpq66z7mdsmfkkxan8-python3.11-z3c-checkversions-3.0-dist
python3.11-z3c-checkversions> Rewriting #!/nix/store/00x3abm7y8j13i6n4sahvbar99irkc7d-python3-3.11.14/bin/python3.11 to #!/nix/store/00x3abm7y8j13i6n4sahvbar99irkc7d-python3-3.11.14
python3.11-z3c-checkversions> wrapping `/nix/store/phbbkzp9p6n0pp52wn9rvkvfvgi4bidj-python3.11-z3c-checkversions-3.0/bin/checkversions'...
python3.11-z3c-checkversions> Executing pythonRemoveTestsDir
python3.11-z3c-checkversions> Finished executing pythonRemoveTestsDir
python3.11-z3c-checkversions> Running phase: installCheckPhase
python3.11-z3c-checkversions> /nix/store/3m29ryfwakvdswxhx1rd1p9r3d9k04h0-python3.11-zope-testrunner-6.6.1/lib/python3.11/site-packages/zope/testrunner/options.py:22: UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html. The pkg_resources package is slated for removal as early as 2025-11-30. Refrain from using this package or pin to Setuptools<81.
python3.11-z3c-checkversions>   import pkg_resources
python3.11-z3c-checkversions> /nix/store/phbbkzp9p6n0pp52wn9rvkvfvgi4bidj-python3.11-z3c-checkversions-3.0/lib/python3.11/site-packages/z3c/checkversions/tests.py:15: DeprecationWarning: The distutils package is deprecated and slated for removal in Python 3.12. Use setuptools or check PEP 632 for potential alternatives
python3.11-z3c-checkversions>   import distutils.log
python3.11-z3c-checkversions> Test-module import failures:
python3.11-z3c-checkversions> 
python3.11-z3c-checkversions> Module: z3c.checkversions.tests
python3.11-z3c-checkversions> 
python3.11-z3c-checkversions> Traceback (most recent call last):
python3.11-z3c-checkversions>   File "/nix/store/phbbkzp9p6n0pp52wn9rvkvfvgi4bidj-python3.11-z3c-checkversions-3.0/lib/python3.11/site-packages/z3c/checkversions/tests.py", line 23, in <module>
python3.11-z3c-checkversions>     from zope.testing import renormalizing
python3.11-z3c-checkversions> ModuleNotFoundError: No module named 'zope.testing'
python3.11-z3c-checkversions> 
python3.11-z3c-checkversions> 
python3.11-z3c-checkversions> 
python3.11-z3c-checkversions> Test-modules with import problems:
python3.11-z3c-checkversions>   z3c.checkversions.tests
python3.11-z3c-checkversions> Total: 0 tests, 0 failures, 1 errors and 0 skipped in 0.000 seconds.
error: Cannot build '/nix/store/vism3lnbz7wz0cmh75h8sm113zs2p3lc-python3.11-z3c-checkversions-3.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/mkbbfg8wv4sljpkpq66z7mdsmfkkxan8-python3.11-z3c-checkversions-3.0-dist
         /nix/store/phbbkzp9p6n0pp52wn9rvkvfvgi4bidj-python3.11-z3c-checkversions-3.0
       Last 25 log lines:
       > checking for references to /build/ in /nix/store/mkbbfg8wv4sljpkpq66z7mdsmfkkxan8-python3.11-z3c-checkversions-3.0-dist...
       > patching script interpreter paths in /nix/store/mkbbfg8wv4sljpkpq66z7mdsmfkkxan8-python3.11-z3c-checkversions-3.0-dist
       > Rewriting #!/nix/store/00x3abm7y8j13i6n4sahvbar99irkc7d-python3-3.11.14/bin/python3.11 to #!/nix/store/00x3abm7y8j13i6n4sahvbar99irkc7d-python3-3.11.14
       > wrapping `/nix/store/phbbkzp9p6n0pp52wn9rvkvfvgi4bidj-python3.11-z3c-checkversions-3.0/bin/checkversions'...
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > Running phase: installCheckPhase
       > /nix/store/3m29ryfwakvdswxhx1rd1p9r3d9k04h0-python3.11-zope-testrunner-6.6.1/lib/python3.11/site-packages/zope/testrunner/options.py:22: UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html. The pkg_resources package is slated for removal as early as 2025-11-30. Refrain from using this package or pin to Setuptools<81.
       >   import pkg_resources
       > /nix/store/phbbkzp9p6n0pp52wn9rvkvfvgi4bidj-python3.11-z3c-checkversions-3.0/lib/python3.11/site-packages/z3c/checkversions/tests.py:15: DeprecationWarning: The distutils package is deprecated and slated for removal in Python 3.12. Use setuptools or check PEP 632 for potential alternatives
       >   import distutils.log
       > Test-module import failures:
       >
       > Module: z3c.checkversions.tests
       >
       > Traceback (most recent call last):
       >   File "/nix/store/phbbkzp9p6n0pp52wn9rvkvfvgi4bidj-python3.11-z3c-checkversions-3.0/lib/python3.11/site-packages/z3c/checkversions/tests.py", line 23, in <module>
       >     from zope.testing import renormalizing
       > ModuleNotFoundError: No module named 'zope.testing'
       >
       >
       >
       > Test-modules with import problems:
       >   z3c.checkversions.tests
       > Total: 0 tests, 0 failures, 1 errors and 0 skipped in 0.000 seconds.
       For full logs, run:
         nix log /nix/store/vism3lnbz7wz0cmh75h8sm113zs2p3lc-python3.11-z3c-checkversions-3.0.drv
```
