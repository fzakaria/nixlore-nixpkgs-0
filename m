From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pylion: update src to use github
Date: Tue, 23 Dec 2025 02:26:40 +0000
Message-ID: <473346.c3684821123@nixpkgs.nixlore.dev>
In-Reply-To: <473346@nixpkgs.nixlore.dev>
References: <473346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473346#issuecomment-3684821123
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #473346
- Attribute: `python3Packages.pylion`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).python3Packages.pylion.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/kla4d09w2jhynjir67r3wpa9hc3rdf12-source.drv
building '/nix/store/kla4d09w2jhynjir67r3wpa9hc3rdf12-source.drv'...
source> structuredAttrs is enabled
source> 
source> trying https://github.com/dtrypogeorgos/pylion/archive/3e6b96b542b97107c622d66b0be0551c3bd9f948.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
source> 100 34406   0 34406   0     0 74153     0  --:--:-- --:--:-- --:--:-- 74153
source> unpacking source archive /build/download.tar.gz

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --rebuild --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).python3Packages.pylion'`
- **Status**: Exit Code: 0

Package Build Logs (Last 100 lines)
```
...
python3.13-pylion> running install_egg_info
python3.13-pylion> Copying pylion.egg-info to build/bdist.linux-x86_64/wheel/./pylion-0.5.3-py3.13.egg-info
python3.13-pylion> running install_scripts
python3.13-pylion> creating build/bdist.linux-x86_64/wheel/pylion-0.5.3.dist-info/WHEEL
python3.13-pylion> creating 'dist/pylion-0.5.3-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
python3.13-pylion> adding 'pylion/__init__.py'
python3.13-pylion> adding 'pylion/functions.py'
python3.13-pylion> adding 'pylion/lammps.py'
python3.13-pylion> adding 'pylion/pylion.py'
python3.13-pylion> adding 'pylion/utils.py'
python3.13-pylion> adding 'pylion/templates/simulation.j2'
python3.13-pylion> adding 'pylion-0.5.3.dist-info/licenses/LICENSE'
python3.13-pylion> adding 'pylion-0.5.3.dist-info/METADATA'
python3.13-pylion> adding 'pylion-0.5.3.dist-info/WHEEL'
python3.13-pylion> adding 'pylion-0.5.3.dist-info/top_level.txt'
python3.13-pylion> adding 'pylion-0.5.3.dist-info/RECORD'
python3.13-pylion> removing build/bdist.linux-x86_64/wheel
python3.13-pylion> Finished executing setuptoolsBuildPhase
python3.13-pylion> Running phase: installPhase
python3.13-pylion> Executing pypaInstallPhase
python3.13-pylion> Successfully installed pylion-0.5.3-py3-none-any.whl
python3.13-pylion> Finished executing pypaInstallPhase
python3.13-pylion> Running phase: pythonOutputDistPhase
python3.13-pylion> Executing pythonOutputDistPhase
python3.13-pylion> Finished executing pythonOutputDistPhase
python3.13-pylion> Running phase: buildSphinxPhase
python3.13-pylion> Executing buildSphinxPhase
python3.13-pylion> Sphinx documentation found in docs
python3.13-pylion> Executing sphinx-build with html builder
python3.13-pylion> Running Sphinx v8.2.3
python3.13-pylion> loading translations [en]... locale_dir /build/source/docs/locales/en/LC_MESSAGES does not exist
python3.13-pylion> locale_dir /build/source/docs/locales/en/LC_MESSAGES does not exist
python3.13-pylion> done
python3.13-pylion> making output directory... done
python3.13-pylion> Converting `source_suffix = '.rst'` to `source_suffix = {'.rst': 'restructuredtext'}`.
python3.13-pylion> locale_dir /build/source/docs/locales/en/LC_MESSAGES does not exist
python3.13-pylion> locale_dir /build/source/docs/locales/en/LC_MESSAGES does not exist
python3.13-pylion> building [mo]: targets for 0 po files that are out of date
python3.13-pylion> writing output... 
python3.13-pylion> building [html]: targets for 7 source files that are out of date
python3.13-pylion> updating environment: locale_dir /build/source/docs/locales/en/LC_MESSAGES does not exist
python3.13-pylion> [new config] 7 added, 0 changed, 0 removed
python3.13-pylion> reading sources... [ 14%] examples
python3.13-pylion> reading sources... [ 29%] extending
python3.13-pylion> reading sources... [ 43%] faq
python3.13-pylion> reading sources... [ 57%] functions
python3.13-pylion> reading sources... [ 71%] gettingstarted
python3.13-pylion> reading sources... [ 86%] index
python3.13-pylion> reading sources... [100%] simulation
python3.13-pylion> 
python3.13-pylion> looking for now-outdated files... none found
python3.13-pylion> pickling environment... done
python3.13-pylion> checking consistency... done
python3.13-pylion> preparing documents... done
python3.13-pylion> copying assets... 
python3.13-pylion> copying static files... 
python3.13-pylion> Writing evaluated template result to /build/source/.sphinx/html/html/_static/basic.css
python3.13-pylion> Writing evaluated template result to /build/source/.sphinx/html/html/_static/documentation_options.js
python3.13-pylion> Writing evaluated template result to /build/source/.sphinx/html/html/_static/language_data.js
python3.13-pylion> Writing evaluated template result to /build/source/.sphinx/html/html/_static/js/versions.js
python3.13-pylion> copying static files: done
python3.13-pylion> copying extra files... 
python3.13-pylion> copying extra files: done
python3.13-pylion> copying assets: done
python3.13-pylion> writing output... [ 14%] examples
python3.13-pylion> writing output... [ 29%] extending
python3.13-pylion> writing output... [ 43%] faq
python3.13-pylion> writing output... [ 57%] functions
python3.13-pylion> writing output... [ 71%] gettingstarted
python3.13-pylion> writing output... [ 86%] index
python3.13-pylion> writing output... [100%] simulation
python3.13-pylion> 
python3.13-pylion> generating indices... genindex py-modindex done
python3.13-pylion> highlighting module code... [ 33%] pylion.functions
python3.13-pylion> highlighting module code... [ 67%] pylion.lammps
python3.13-pylion> highlighting module code... [100%] pylion.pylion
python3.13-pylion> 
python3.13-pylion> writing additional pages... search done
python3.13-pylion> dumping search index in English (code: en)... done
python3.13-pylion> dumping object inventory... done
python3.13-pylion> build succeeded.
python3.13-pylion> 
python3.13-pylion> The HTML pages are in .sphinx/html/html.
python3.13-pylion> Running phase: installSphinxPhase
python3.13-pylion> Executing installSphinxPhase
python3.13-pylion> Running phase: fixupPhase
python3.13-pylion> shrinking RPATHs of ELF executables and libraries in /nix/store/ggnx9ihyy64kwxz8189xmd6p4ykmmpcs-python3.13-pylion-0.5.3
python3.13-pylion> checking for references to /build/ in /nix/store/ggnx9ihyy64kwxz8189xmd6p4ykmmpcs-python3.13-pylion-0.5.3...
python3.13-pylion> patching script interpreter paths in /nix/store/ggnx9ihyy64kwxz8189xmd6p4ykmmpcs-python3.13-pylion-0.5.3
python3.13-pylion> stripping (with command strip and flags -S -p) in  /nix/store/ggnx9ihyy64kwxz8189xmd6p4ykmmpcs-python3.13-pylion-0.5.3/lib
python3.13-pylion> shrinking RPATHs of ELF executables and libraries in /nix/store/jy08azskknw6cvpbgzgbyzdf0cb2qc58-python3.13-pylion-0.5.3-dist
python3.13-pylion> checking for references to /build/ in /nix/store/jy08azskknw6cvpbgzgbyzdf0cb2qc58-python3.13-pylion-0.5.3-dist...
python3.13-pylion> patching script interpreter paths in /nix/store/jy08azskknw6cvpbgzgbyzdf0cb2qc58-python3.13-pylion-0.5.3-dist
python3.13-pylion> Executing pythonRemoveTestsDir
python3.13-pylion> Finished executing pythonRemoveTestsDir
python3.13-pylion> Running phase: pythonCatchConflictsPhase
python3.13-pylion> Running phase: pythonRemoveBinBytecodePhase
python3.13-pylion> Running phase: pythonImportsCheckPhase
python3.13-pylion> Executing pythonImportsCheckPhase
python3.13-pylion> Check whether the following modules can be imported: pylion
```
