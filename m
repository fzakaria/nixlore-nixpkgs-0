From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypng: update src.hash
Date: Tue, 23 Dec 2025 03:15:06 +0000
Message-ID: <470438.c3684918929@nixpkgs.nixlore.dev>
In-Reply-To: <470438@nixpkgs.nixlore.dev>
References: <470438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470438#issuecomment-3684918929
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #470438
- Attribute: `python3Packages.pypng`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).python3Packages.pypng.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/qnvinpfljm8a2ph60nj4m0iyr6d99z5n-source.drv
building '/nix/store/qnvinpfljm8a2ph60nj4m0iyr6d99z5n-source.drv'...
source> structuredAttrs is enabled
source> 
source> trying https://gitlab.com/api/v4/projects/drj11%2Fpypng/repository/archive.tar.gz?sha=refs%2Ftags%2Fpypng-0.20231004.0
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source> 100 122906   0 122906   0     0 264158     0  --:--:-- --:--:-- --:--:-- 264313
source> unpacking source archive /build/archive.tar.gz?sha=refs%2Ftags%2Fpypng-0.20231004.0

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --rebuild --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).python3Packages.pypng'`
- **Status**: Exit Code: 0

Package Build Logs (Last 100 lines)
```
...
python3.13-pypng> changing mode of build/bdist.linux-x86_64/wheel/pypng-0.20231004.0.data/scripts/pripalpng to 755
python3.13-pypng> changing mode of build/bdist.linux-x86_64/wheel/pypng-0.20231004.0.data/scripts/pripamtopng to 755
python3.13-pypng> changing mode of build/bdist.linux-x86_64/wheel/pypng-0.20231004.0.data/scripts/priplan9topng to 755
python3.13-pypng> changing mode of build/bdist.linux-x86_64/wheel/pypng-0.20231004.0.data/scripts/pripnglsch to 755
python3.13-pypng> changing mode of build/bdist.linux-x86_64/wheel/pypng-0.20231004.0.data/scripts/pripngtopam to 755
python3.13-pypng> changing mode of build/bdist.linux-x86_64/wheel/pypng-0.20231004.0.data/scripts/prirowpng to 755
python3.13-pypng> changing mode of build/bdist.linux-x86_64/wheel/pypng-0.20231004.0.data/scripts/priweavepng to 755
python3.13-pypng> creating build/bdist.linux-x86_64/wheel/pypng-0.20231004.0.dist-info/WHEEL
python3.13-pypng> creating '/build/source/dist/.tmp-v55ik_ml/pypng-0.20231004.0-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
python3.13-pypng> adding 'png.py'
python3.13-pypng> adding 'pngsuite.py'
python3.13-pypng> adding 'pypng-0.20231004.0.data/scripts/prichunkpng'
python3.13-pypng> adding 'pypng-0.20231004.0.data/scripts/pricolpng'
python3.13-pypng> adding 'pypng-0.20231004.0.data/scripts/priditherpng'
python3.13-pypng> adding 'pypng-0.20231004.0.data/scripts/priforgepng'
python3.13-pypng> adding 'pypng-0.20231004.0.data/scripts/prigreypng'
python3.13-pypng> adding 'pypng-0.20231004.0.data/scripts/pripalpng'
python3.13-pypng> adding 'pypng-0.20231004.0.data/scripts/pripamtopng'
python3.13-pypng> adding 'pypng-0.20231004.0.data/scripts/priplan9topng'
python3.13-pypng> adding 'pypng-0.20231004.0.data/scripts/pripnglsch'
python3.13-pypng> adding 'pypng-0.20231004.0.data/scripts/pripngtopam'
python3.13-pypng> adding 'pypng-0.20231004.0.data/scripts/prirowpng'
python3.13-pypng> adding 'pypng-0.20231004.0.data/scripts/priweavepng'
python3.13-pypng> adding 'pypng-0.20231004.0.dist-info/licenses/LICENCE'
python3.13-pypng> adding 'pypng-0.20231004.0.dist-info/METADATA'
python3.13-pypng> adding 'pypng-0.20231004.0.dist-info/WHEEL'
python3.13-pypng> adding 'pypng-0.20231004.0.dist-info/top_level.txt'
python3.13-pypng> adding 'pypng-0.20231004.0.dist-info/RECORD'
python3.13-pypng> removing build/bdist.linux-x86_64/wheel
python3.13-pypng> Successfully built pypng-0.20231004.0-py3-none-any.whl
python3.13-pypng> Finished creating a wheel...
python3.13-pypng> Finished executing pypaBuildPhase
python3.13-pypng> Running phase: pythonRuntimeDepsCheckHook
python3.13-pypng> Executing pythonRuntimeDepsCheck
python3.13-pypng> Checking runtime dependencies for pypng-0.20231004.0-py3-none-any.whl
python3.13-pypng> Finished executing pythonRuntimeDepsCheck
python3.13-pypng> Running phase: installPhase
python3.13-pypng> Executing pypaInstallPhase
python3.13-pypng> Successfully installed pypng-0.20231004.0-py3-none-any.whl
python3.13-pypng> Finished executing pypaInstallPhase
python3.13-pypng> Running phase: pythonOutputDistPhase
python3.13-pypng> Executing pythonOutputDistPhase
python3.13-pypng> Finished executing pythonOutputDistPhase
python3.13-pypng> Running phase: fixupPhase
python3.13-pypng> shrinking RPATHs of ELF executables and libraries in /nix/store/h5xd4nqgw130h9idscl4rissd3fwma79-python3.13-pypng-0.20231004.0
python3.13-pypng> checking for references to /build/ in /nix/store/h5xd4nqgw130h9idscl4rissd3fwma79-python3.13-pypng-0.20231004.0...
python3.13-pypng> patching script interpreter paths in /nix/store/h5xd4nqgw130h9idscl4rissd3fwma79-python3.13-pypng-0.20231004.0
python3.13-pypng> stripping (with command strip and flags -S -p) in  /nix/store/h5xd4nqgw130h9idscl4rissd3fwma79-python3.13-pypng-0.20231004.0/lib /nix/store/h5xd4nqgw130h9idscl4rissd3fwma79-python3.13-pypng-0.20231004.0/bin
python3.13-pypng> shrinking RPATHs of ELF executables and libraries in /nix/store/hagz6hkjjn2yc9rp1qbn0h180xl6d049-python3.13-pypng-0.20231004.0-dist
python3.13-pypng> checking for references to /build/ in /nix/store/hagz6hkjjn2yc9rp1qbn0h180xl6d049-python3.13-pypng-0.20231004.0-dist...
python3.13-pypng> patching script interpreter paths in /nix/store/hagz6hkjjn2yc9rp1qbn0h180xl6d049-python3.13-pypng-0.20231004.0-dist
python3.13-pypng> Rewriting #!/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3.13 to #!/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9
python3.13-pypng> wrapping `/nix/store/h5xd4nqgw130h9idscl4rissd3fwma79-python3.13-pypng-0.20231004.0/bin/prichunkpng'...
python3.13-pypng> Rewriting #!/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3.13 to #!/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9
python3.13-pypng> wrapping `/nix/store/h5xd4nqgw130h9idscl4rissd3fwma79-python3.13-pypng-0.20231004.0/bin/pricolpng'...
python3.13-pypng> Rewriting #!/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3.13 to #!/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9
python3.13-pypng> wrapping `/nix/store/h5xd4nqgw130h9idscl4rissd3fwma79-python3.13-pypng-0.20231004.0/bin/priditherpng'...
python3.13-pypng> Rewriting #!/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3.13 to #!/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9
python3.13-pypng> wrapping `/nix/store/h5xd4nqgw130h9idscl4rissd3fwma79-python3.13-pypng-0.20231004.0/bin/priforgepng'...
python3.13-pypng> Rewriting #!/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3.13 to #!/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9
python3.13-pypng> wrapping `/nix/store/h5xd4nqgw130h9idscl4rissd3fwma79-python3.13-pypng-0.20231004.0/bin/prigreypng'...
python3.13-pypng> Rewriting #!/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3.13 to #!/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9
python3.13-pypng> wrapping `/nix/store/h5xd4nqgw130h9idscl4rissd3fwma79-python3.13-pypng-0.20231004.0/bin/pripalpng'...
python3.13-pypng> Rewriting #!/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3.13 to #!/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9
python3.13-pypng> wrapping `/nix/store/h5xd4nqgw130h9idscl4rissd3fwma79-python3.13-pypng-0.20231004.0/bin/pripamtopng'...
python3.13-pypng> Rewriting #!/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3.13 to #!/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9
python3.13-pypng> wrapping `/nix/store/h5xd4nqgw130h9idscl4rissd3fwma79-python3.13-pypng-0.20231004.0/bin/priplan9topng'...
python3.13-pypng> Rewriting #!/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3.13 to #!/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9
python3.13-pypng> wrapping `/nix/store/h5xd4nqgw130h9idscl4rissd3fwma79-python3.13-pypng-0.20231004.0/bin/pripnglsch'...
python3.13-pypng> Rewriting #!/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3.13 to #!/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9
python3.13-pypng> wrapping `/nix/store/h5xd4nqgw130h9idscl4rissd3fwma79-python3.13-pypng-0.20231004.0/bin/pripngtopam'...
python3.13-pypng> Rewriting #!/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3.13 to #!/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9
python3.13-pypng> wrapping `/nix/store/h5xd4nqgw130h9idscl4rissd3fwma79-python3.13-pypng-0.20231004.0/bin/prirowpng'...
python3.13-pypng> Rewriting #!/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3.13 to #!/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9
python3.13-pypng> wrapping `/nix/store/h5xd4nqgw130h9idscl4rissd3fwma79-python3.13-pypng-0.20231004.0/bin/priweavepng'...
python3.13-pypng> Executing pythonRemoveTestsDir
python3.13-pypng> Finished executing pythonRemoveTestsDir
python3.13-pypng> Running phase: installCheckPhase
python3.13-pypng> no Makefile or custom installCheckPhase, doing nothing
python3.13-pypng> Running phase: pythonCatchConflictsPhase
python3.13-pypng> Running phase: pythonRemoveBinBytecodePhase
python3.13-pypng> Running phase: pythonImportsCheckPhase
python3.13-pypng> Executing pythonImportsCheckPhase
python3.13-pypng> Check whether the following modules can be imported: png pngsuite
python3.13-pypng> Running phase: pytestCheckPhase
python3.13-pypng> Executing pytestCheckPhase
python3.13-pypng> pytest flags: -m pytest
python3.13-pypng> ============================= test session starts ==============================
python3.13-pypng> platform linux -- Python 3.13.9, pytest-8.4.2, pluggy-1.6.0
python3.13-pypng> rootdir: /build/source
python3.13-pypng> configfile: pyproject.toml
python3.13-pypng> collected 104 items                                                            
python3.13-pypng> 
python3.13-pypng> code/test_png.py ....................................................... [ 52%]
python3.13-pypng> ...ssssss.................s......................                        [100%]
python3.13-pypng> 
python3.13-pypng> ======================== 97 passed, 7 skipped in 0.14s =========================
python3.13-pypng> Finished executing pytestCheckPhase
python3.13-pypng> Running phase: pytestcachePhase
python3.13-pypng> Running phase: pytestRemoveBytecodePhase
```
