From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyrseas: fix rev
Date: Tue, 23 Dec 2025 02:45:44 +0000
Message-ID: <473088.c3684851246@nixpkgs.nixlore.dev>
In-Reply-To: <473088@nixpkgs.nixlore.dev>
References: <473088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473088#issuecomment-3684851246
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #473088
- Attribute: `pyrseas`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).pyrseas.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/66k7lzv6386abars88an53yzxbz97cbi-source.drv
building '/nix/store/66k7lzv6386abars88an53yzxbz97cbi-source.drv'...
source> structuredAttrs is enabled
source> 
source> trying https://github.com/perseas/Pyrseas/archive/refs/tags/v0.9.1.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
source> 100 177861   0 177861   0     0 192979     0  --:--:-- --:--:-- --:--:--  2160k
source> unpacking source archive /build/download.tar.gz

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --rebuild --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).pyrseas'`
- **Status**: Exit Code: 0

Package Build Logs (Last 100 lines)
```
...
pyrseas> adding 'pyrseas/augment/__init__.py'
pyrseas> adding 'pyrseas/augment/audit.py'
pyrseas> adding 'pyrseas/augment/column.py'
pyrseas> adding 'pyrseas/augment/function.py'
pyrseas> adding 'pyrseas/augment/schema.py'
pyrseas> adding 'pyrseas/augment/table.py'
pyrseas> adding 'pyrseas/augment/trigger.py'
pyrseas> adding 'pyrseas/dbobject/__init__.py'
pyrseas> adding 'pyrseas/dbobject/cast.py'
pyrseas> adding 'pyrseas/dbobject/collation.py'
pyrseas> adding 'pyrseas/dbobject/column.py'
pyrseas> adding 'pyrseas/dbobject/constraint.py'
pyrseas> adding 'pyrseas/dbobject/conversion.py'
pyrseas> adding 'pyrseas/dbobject/dbtype.py'
pyrseas> adding 'pyrseas/dbobject/eventtrig.py'
pyrseas> adding 'pyrseas/dbobject/extension.py'
pyrseas> adding 'pyrseas/dbobject/foreign.py'
pyrseas> adding 'pyrseas/dbobject/function.py'
pyrseas> adding 'pyrseas/dbobject/index.py'
pyrseas> adding 'pyrseas/dbobject/language.py'
pyrseas> adding 'pyrseas/dbobject/operator.py'
pyrseas> adding 'pyrseas/dbobject/operclass.py'
pyrseas> adding 'pyrseas/dbobject/operfamily.py'
pyrseas> adding 'pyrseas/dbobject/privileges.py'
pyrseas> adding 'pyrseas/dbobject/rule.py'
pyrseas> adding 'pyrseas/dbobject/schema.py'
pyrseas> adding 'pyrseas/dbobject/table.py'
pyrseas> adding 'pyrseas/dbobject/textsearch.py'
pyrseas> adding 'pyrseas/dbobject/trigger.py'
pyrseas> adding 'pyrseas/dbobject/view.py'
pyrseas> adding 'pyrseas/lib/__init__.py'
pyrseas> adding 'pyrseas/lib/dbutils.py'
pyrseas> adding 'pyrseas/lib/pycompat.py'
pyrseas> adding 'pyrseas-0.9.1.dist-info/licenses/AUTHORS.rst'
pyrseas> adding 'pyrseas-0.9.1.dist-info/licenses/LICENSE'
pyrseas> adding 'pyrseas-0.9.1.dist-info/METADATA'
pyrseas> adding 'pyrseas-0.9.1.dist-info/WHEEL'
pyrseas> adding 'pyrseas-0.9.1.dist-info/entry_points.txt'
pyrseas> adding 'pyrseas-0.9.1.dist-info/top_level.txt'
pyrseas> adding 'pyrseas-0.9.1.dist-info/RECORD'
pyrseas> removing build/bdist.linux-x86_64/wheel
pyrseas> Successfully built pyrseas-0.9.1-py2.py3-none-any.whl
pyrseas> Finished creating a wheel...
pyrseas> Finished executing pypaBuildPhase
pyrseas> Running phase: pythonRuntimeDepsCheckHook
pyrseas> Executing pythonRuntimeDepsCheck
pyrseas> Checking runtime dependencies for pyrseas-0.9.1-py2.py3-none-any.whl
pyrseas> Finished executing pythonRuntimeDepsCheck
pyrseas> Running phase: installPhase
pyrseas> Executing pypaInstallPhase
pyrseas> /nix/store/xi7101dzd9fx9xwhmlam61vzmhiy5nps-pyrseas-0.9.1/lib/python3.13/site-packages/pyrseas/database.py:272: SyntaxWarning: invalid escape sequence '\s'
pyrseas>   ':(relid|funcid)\s+(\d+)', 'g') AS depid
pyrseas> /nix/store/xi7101dzd9fx9xwhmlam61vzmhiy5nps-pyrseas-0.9.1/lib/python3.13/site-packages/pyrseas/database.py:272: SyntaxWarning: invalid escape sequence '\s'
pyrseas>   ':(relid|funcid)\s+(\d+)', 'g') AS depid
pyrseas> /nix/store/xi7101dzd9fx9xwhmlam61vzmhiy5nps-pyrseas-0.9.1/lib/python3.13/site-packages/pyrseas/dbobject/constraint.py:145: SyntaxWarning: invalid escape sequence '\_'
pyrseas>   AND nspname NOT LIKE 'pg_temp\_%'
pyrseas> /nix/store/xi7101dzd9fx9xwhmlam61vzmhiy5nps-pyrseas-0.9.1/lib/python3.13/site-packages/pyrseas/dbobject/constraint.py:278: SyntaxWarning: invalid escape sequence '\_'
pyrseas>   AND nspname NOT LIKE 'pg_temp\_%'
pyrseas> /nix/store/xi7101dzd9fx9xwhmlam61vzmhiy5nps-pyrseas-0.9.1/lib/python3.13/site-packages/pyrseas/dbobject/constraint.py:428: SyntaxWarning: invalid escape sequence '\_'
pyrseas>   AND nspname NOT LIKE 'pg_temp\_%'
pyrseas> /nix/store/xi7101dzd9fx9xwhmlam61vzmhiy5nps-pyrseas-0.9.1/lib/python3.13/site-packages/pyrseas/dbobject/constraint.py:642: SyntaxWarning: invalid escape sequence '\_'
pyrseas>   AND nspname NOT LIKE 'pg_temp\_%'
pyrseas> /nix/store/xi7101dzd9fx9xwhmlam61vzmhiy5nps-pyrseas-0.9.1/lib/python3.13/site-packages/pyrseas/dbobject/constraint.py:145: SyntaxWarning: invalid escape sequence '\_'
pyrseas>   AND nspname NOT LIKE 'pg_temp\_%'
pyrseas> /nix/store/xi7101dzd9fx9xwhmlam61vzmhiy5nps-pyrseas-0.9.1/lib/python3.13/site-packages/pyrseas/dbobject/constraint.py:278: SyntaxWarning: invalid escape sequence '\_'
pyrseas>   AND nspname NOT LIKE 'pg_temp\_%'
pyrseas> /nix/store/xi7101dzd9fx9xwhmlam61vzmhiy5nps-pyrseas-0.9.1/lib/python3.13/site-packages/pyrseas/dbobject/constraint.py:428: SyntaxWarning: invalid escape sequence '\_'
pyrseas>   AND nspname NOT LIKE 'pg_temp\_%'
pyrseas> /nix/store/xi7101dzd9fx9xwhmlam61vzmhiy5nps-pyrseas-0.9.1/lib/python3.13/site-packages/pyrseas/dbobject/constraint.py:642: SyntaxWarning: invalid escape sequence '\_'
pyrseas>   AND nspname NOT LIKE 'pg_temp\_%'
pyrseas> /nix/store/xi7101dzd9fx9xwhmlam61vzmhiy5nps-pyrseas-0.9.1/lib/python3.13/site-packages/pyrseas/dbobject/schema.py:53: SyntaxWarning: invalid escape sequence '\_'
pyrseas>   AND nspname NOT LIKE 'pg_temp\_%'
pyrseas> /nix/store/xi7101dzd9fx9xwhmlam61vzmhiy5nps-pyrseas-0.9.1/lib/python3.13/site-packages/pyrseas/dbobject/schema.py:53: SyntaxWarning: invalid escape sequence '\_'
pyrseas>   AND nspname NOT LIKE 'pg_temp\_%'
pyrseas> Successfully installed pyrseas-0.9.1-py2.py3-none-any.whl
pyrseas> Finished executing pypaInstallPhase
pyrseas> Running phase: pythonOutputDistPhase
pyrseas> Executing pythonOutputDistPhase
pyrseas> Finished executing pythonOutputDistPhase
pyrseas> Running phase: fixupPhase
pyrseas> shrinking RPATHs of ELF executables and libraries in /nix/store/xi7101dzd9fx9xwhmlam61vzmhiy5nps-pyrseas-0.9.1
pyrseas> checking for references to /build/ in /nix/store/xi7101dzd9fx9xwhmlam61vzmhiy5nps-pyrseas-0.9.1...
pyrseas> patching script interpreter paths in /nix/store/xi7101dzd9fx9xwhmlam61vzmhiy5nps-pyrseas-0.9.1
pyrseas> stripping (with command strip and flags -S -p) in  /nix/store/xi7101dzd9fx9xwhmlam61vzmhiy5nps-pyrseas-0.9.1/lib /nix/store/xi7101dzd9fx9xwhmlam61vzmhiy5nps-pyrseas-0.9.1/bin
pyrseas> shrinking RPATHs of ELF executables and libraries in /nix/store/qs6rnwi9bksrvn4d54fjas93nnl7kih6-pyrseas-0.9.1-dist
pyrseas> checking for references to /build/ in /nix/store/qs6rnwi9bksrvn4d54fjas93nnl7kih6-pyrseas-0.9.1-dist...
pyrseas> patching script interpreter paths in /nix/store/qs6rnwi9bksrvn4d54fjas93nnl7kih6-pyrseas-0.9.1-dist
pyrseas> Rewriting #!/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3.13 to #!/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9
pyrseas> wrapping `/nix/store/xi7101dzd9fx9xwhmlam61vzmhiy5nps-pyrseas-0.9.1/bin/dbaugment'...
pyrseas> Rewriting #!/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3.13 to #!/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9
pyrseas> wrapping `/nix/store/xi7101dzd9fx9xwhmlam61vzmhiy5nps-pyrseas-0.9.1/bin/dbtoyaml'...
pyrseas> Rewriting #!/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3.13 to #!/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9
pyrseas> wrapping `/nix/store/xi7101dzd9fx9xwhmlam61vzmhiy5nps-pyrseas-0.9.1/bin/yamltodb'...
pyrseas> Executing pythonRemoveTestsDir
pyrseas> Finished executing pythonRemoveTestsDir
pyrseas> Running phase: pythonCatchConflictsPhase
pyrseas> Running phase: pythonRemoveBinBytecodePhase
pyrseas> Running phase: pythonImportsCheckPhase
pyrseas> Executing pythonImportsCheckPhase
pyrseas> Check whether the following modules can be imported: pyrseas
```
