From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grav: 1.7.50.3 -> 1.7.49.4
Date: Tue, 23 Dec 2025 02:24:02 +0000
Message-ID: <472880.c3684817164@nixpkgs.nixlore.dev>
In-Reply-To: <472880@nixpkgs.nixlore.dev>
References: <472880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472880#issuecomment-3684817164
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #472880
- Attribute: `grav`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).grav.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/mkz0q7wlav4g9djdgs58w10dxjng108r-source.drv
building '/nix/store/mkz0q7wlav4g9djdgs58w10dxjng108r-source.drv'...
source> structuredAttrs is enabled
source> 
source> trying https://github.com/getgrav/grav/releases/download/1.7.49.4/grav-admin-v1.7.49.4.zip
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
source> 100 18719k 100 18719k   0     0 23544k     0  --:--:-- --:--:-- --:--:-- 76195k
source> unpacking source archive /build/grav-admin-v1.7.49.4.zip

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).grav'`
- **Status**: Exit Code: 0

Package Build Logs
```
this derivation will be built:
  /nix/store/1vhsbq1dz7f4yd6z17k4bg2hwvrjwi4m-grav-1.7.49.4.drv
building '/nix/store/1vhsbq1dz7f4yd6z17k4bg2hwvrjwi4m-grav-1.7.49.4.drv'...
grav> Running phase: unpackPhase
grav> unpacking source archive /nix/store/ypy5f69hkl9isvn5s55xafsr4hr6inpg-source
grav> source root is source
grav> Running phase: patchPhase
grav> applying patch /nix/store/v9lgr97j78fnpqyd522wkagnvn27l5v6-01-nix.patch
grav> patching file system/src/Grav/Common/Cache.php
grav> Hunk #1 succeeded at 568 (offset 51 lines).
grav> Hunk #2 succeeded at 595 (offset 51 lines).
grav> patching file system/src/Grav/Console/Gpm/SelfupgradeCommand.php
grav> Running phase: updateAutotoolsGnuConfigScriptsPhase
grav> Running phase: configurePhase
grav> no configure script, doing nothing
grav> Running phase: buildPhase
grav> no Makefile or custom buildPhase, doing nothing
grav> Running phase: installPhase
grav> Running phase: fixupPhase
grav> shrinking RPATHs of ELF executables and libraries in /nix/store/6b78cnhaml2g3b8mkbwq2makps13am01-grav-1.7.49.4
grav> checking for references to /build/ in /nix/store/6b78cnhaml2g3b8mkbwq2makps13am01-grav-1.7.49.4...
grav> patching script interpreter paths in /nix/store/6b78cnhaml2g3b8mkbwq2makps13am01-grav-1.7.49.4
grav> /nix/store/6b78cnhaml2g3b8mkbwq2makps13am01-grav-1.7.49.4/user/plugins/form/scss.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
grav> /nix/store/6b78cnhaml2g3b8mkbwq2makps13am01-grav-1.7.49.4/user/plugins/admin/themes/grav/watch.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
grav> /nix/store/6b78cnhaml2g3b8mkbwq2makps13am01-grav-1.7.49.4/user/plugins/flex-objects/watch.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"

```
