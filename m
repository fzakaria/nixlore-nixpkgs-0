From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pandas-ta: use fetchurl, mark unfree
Date: Tue, 23 Dec 2025 02:44:22 +0000
Message-ID: <473333.c3684848662@nixpkgs.nixlore.dev>
In-Reply-To: <473333@nixpkgs.nixlore.dev>
References: <473333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473333#issuecomment-3684848662
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #473333
- Attribute: `python3Packages.pandas-ta`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).python3Packages.pandas-ta.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/gkx1kdyw830nzdv7v9fsgg2azw4hq1aj-pandas_ta-0.3.14b.tar.gz.drv
building '/nix/store/gkx1kdyw830nzdv7v9fsgg2azw4hq1aj-pandas_ta-0.3.14b.tar.gz.drv'...
pandas_ta> structuredAttrs is enabled
pandas_ta> 
pandas_ta> trying https://www.pandas-ta.dev/assets/zip/pandas_ta-0.3.14b.tar.gz
pandas_ta>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
pandas_ta>                                  Dload  Upload   Total   Spent    Left  Speed
pandas_ta> 100 115089 100 115089   0     0 411545     0  --:--:-- --:--:-- --:--:-- 412505

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --rebuild --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).python3Packages.pandas-ta'`
- **Status**: Exit Code: 0

Package Build Logs
```
checking outputs of '/nix/store/cjvaff3j6crvcp2jk35nc8d7s7hl5gcd-python3.13-pandas-ta-0.3.14b.drv'...
python3.13-pandas-ta> Sourcing python-remove-tests-dir-hook
python3.13-pandas-ta> Sourcing python-catch-conflicts-hook.sh
python3.13-pandas-ta> Sourcing python-remove-bin-bytecode-hook.sh
python3.13-pandas-ta> Sourcing pypa-build-hook
python3.13-pandas-ta> Using pypaBuildPhase
python3.13-pandas-ta> Sourcing python-runtime-deps-check-hook
python3.13-pandas-ta> Using pythonRuntimeDepsCheckHook
python3.13-pandas-ta> Sourcing pypa-install-hook
python3.13-pandas-ta> Using pypaInstallPhase
python3.13-pandas-ta> Sourcing python-imports-check-hook.sh
python3.13-pandas-ta> Using pythonImportsCheckPhase
python3.13-pandas-ta> Sourcing python-namespaces-hook
python3.13-pandas-ta> Sourcing python-catch-conflicts-hook.sh
python3.13-pandas-ta> Running phase: unpackPhase
python3.13-pandas-ta> unpacking source archive /nix/store/mg0gmv85p8k6md8yyx5wai4ai8xc91rg-pandas_ta-0.3.14b.tar.gz
python3.13-pandas-ta> source root is pandas_ta-0.3.14b
python3.13-pandas-ta> setting SOURCE_DATE_EPOCH to timestamp 1627505398 of file "pandas_ta-0.3.14b/PKG-INFO"
python3.13-pandas-ta> Running phase: patchPhase
python3.13-pandas-ta> Running phase: updateAutotoolsGnuConfigScriptsPhase
python3.13-pandas-ta> Running phase: configurePhase
python3.13-pandas-ta> no configure script, doing nothing
python3.13-pandas-ta> Running phase: buildPhase
python3.13-pandas-ta> Executing pypaBuildPhase
python3.13-pandas-ta> Creating a wheel...
python3.13-pandas-ta> pypa build flags: --no-isolation --outdir dist/ --wheel
python3.13-pandas-ta> * Getting build dependencies for wheel...
python3.13-pandas-ta> /nix/store/jjqasz9apcfs8x1jm71dv81ayaqvfrln-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/dist.py:332: InformationOnly: Normalizing '0.3.14b' to '0.3.14b0'
python3.13-pandas-ta>   self.metadata.version = self._normalize_version(self.metadata.version)
python3.13-pandas-ta> /nix/store/jjqasz9apcfs8x1jm71dv81ayaqvfrln-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/dist.py:759: SetuptoolsDeprecationWarning: License classifiers are deprecated.
python3.13-pandas-ta> !!
python3.13-pandas-ta> 
python3.13-pandas-ta>         ********************************************************************************
python3.13-pandas-ta>         Please consider removing the following classifiers in favor of a SPDX license expression:
python3.13-pandas-ta> 
python3.13-pandas-ta>         License :: OSI Approved :: MIT License
python3.13-pandas-ta> 
python3.13-pandas-ta>         See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
python3.13-pandas-ta>         ********************************************************************************
python3.13-pandas-ta> 
python3.13-pandas-ta> !!
python3.13-pandas-ta>   self._finalize_license_expression()
python3.13-pandas-ta> * Building wheel...
python3.13-pandas-ta> /nix/store/jjqasz9apcfs8x1jm71dv81ayaqvfrln-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/dist.py:332: InformationOnly: Normalizing '0.3.14b' to '0.3.14b0'
python3.13-pandas-ta>   self.metadata.version = self._normalize_version(self.metadata.version)
python3.13-pandas-ta> /nix/store/jjqasz9apcfs8x1jm71dv81ayaqvfrln-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/dist.py:759: SetuptoolsDeprecationWarning: License classifiers are deprecated.
python3.13-pandas-ta> !!
python3.13-pandas-ta> 
python3.13-pandas-ta>         ********************************************************************************
python3.13-pandas-ta>         Please consider removing the following classifiers in favor of a SPDX license expression:
python3.13-pandas-ta> 
python3.13-pandas-ta>         License :: OSI Approved :: MIT License
python3.13-pandas-ta> 
python3.13-pandas-ta>         See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
python3.13-pandas-ta>         ********************************************************************************
python3.13-pandas-ta> 
python3.13-pandas-ta> !!
python3.13-pandas-ta>   self._finalize_license_expression()
python3.13-pandas-ta> Successfully built pandas_ta-0.3.14b0-py3-none-any.whl
python3.13-pandas-ta> Finished creating a wheel...
python3.13-pandas-ta> Finished executing pypaBuildPhase
python3.13-pandas-ta> Running phase: pythonRuntimeDepsCheckHook
python3.13-pandas-ta> Executing pythonRuntimeDepsCheck
python3.13-pandas-ta> Checking runtime dependencies for pandas_ta-0.3.14b0-py3-none-any.whl
python3.13-pandas-ta> Finished executing pythonRuntimeDepsCheck
python3.13-pandas-ta> Running phase: installPhase
python3.13-pandas-ta> Executing pypaInstallPhase
python3.13-pandas-ta> /nix/store/6517xdg9mmw7akpfbgd9iw4gvm2pf5m3-python3.13-pandas-ta-0.3.14b/lib/python3.13/site-packages/pandas_ta/utils/_core.py:14: SyntaxWarning: invalid escape sequence '\g'
python3.13-pandas-ta>   return re_.sub("([a-z])([A-Z])","\g<1> \g<2>", x).title()
python3.13-pandas-ta> /nix/store/6517xdg9mmw7akpfbgd9iw4gvm2pf5m3-python3.13-pandas-ta-0.3.14b/lib/python3.13/site-packages/pandas_ta/utils/_core.py:14: SyntaxWarning: invalid escape sequence '\g'
python3.13-pandas-ta>   return re_.sub("([a-z])([A-Z])","\g<1> \g<2>", x).title()
python3.13-pandas-ta> Successfully installed pandas_ta-0.3.14b0-py3-none-any.whl
python3.13-pandas-ta> Finished executing pypaInstallPhase
python3.13-pandas-ta> Running phase: pythonOutputDistPhase
python3.13-pandas-ta> Executing pythonOutputDistPhase
python3.13-pandas-ta> Finished executing pythonOutputDistPhase
python3.13-pandas-ta> Running phase: fixupPhase
python3.13-pandas-ta> shrinking RPATHs of ELF executables and libraries in /nix/store/6517xdg9mmw7akpfbgd9iw4gvm2pf5m3-python3.13-pandas-ta-0.3.14b
python3.13-pandas-ta> checking for references to /build/ in /nix/store/6517xdg9mmw7akpfbgd9iw4gvm2pf5m3-python3.13-pandas-ta-0.3.14b...
python3.13-pandas-ta> patching script interpreter paths in /nix/store/6517xdg9mmw7akpfbgd9iw4gvm2pf5m3-python3.13-pandas-ta-0.3.14b
python3.13-pandas-ta> stripping (with command strip and flags -S -p) in  /nix/store/6517xdg9mmw7akpfbgd9iw4gvm2pf5m3-python3.13-pandas-ta-0.3.14b/lib
python3.13-pandas-ta> shrinking RPATHs of ELF executables and libraries in /nix/store/kmgaz8kj2y7s1251092g0zxq2q6r2xd8-python3.13-pandas-ta-0.3.14b-dist
python3.13-pandas-ta> checking for references to /build/ in /nix/store/kmgaz8kj2y7s1251092g0zxq2q6r2xd8-python3.13-pandas-ta-0.3.14b-dist...
python3.13-pandas-ta> patching script interpreter paths in /nix/store/kmgaz8kj2y7s1251092g0zxq2q6r2xd8-python3.13-pandas-ta-0.3.14b-dist
python3.13-pandas-ta> Executing pythonRemoveTestsDir
python3.13-pandas-ta> Finished executing pythonRemoveTestsDir
python3.13-pandas-ta> Running phase: pythonCatchConflictsPhase
python3.13-pandas-ta> Running phase: pythonRemoveBinBytecodePhase
python3.13-pandas-ta> Running phase: pythonImportsCheckPhase
python3.13-pandas-ta> Executing pythonImportsCheckPhase
python3.13-pandas-ta> Check whether the following modules can be imported: pandas_ta
python3.13-pandas-ta> /nix/store/6517xdg9mmw7akpfbgd9iw4gvm2pf5m3-python3.13-pandas-ta-0.3.14b/lib/python3.13/site-packages/pandas_ta/__init__.py:7: UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html. The pkg_resources package is slated for removal as early as 2025-11-30. Refrain from using this package or pin to Setuptools<81.
python3.13-pandas-ta>   from pkg_resources import get_distribution, DistributionNotFound

```
