From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] saxon: update dead src.url
Date: Tue, 23 Dec 2025 02:30:29 +0000
Message-ID: <472199.c3684826087@nixpkgs.nixlore.dev>
In-Reply-To: <472199@nixpkgs.nixlore.dev>
References: <472199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472199#issuecomment-3684826087
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #472199
- Attribute: `saxon`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).saxon.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/hyl93f4h36hspxixzblg6vw5x1f45j73-saxon6_5_3.zip.drv
building '/nix/store/hyl93f4h36hspxixzblg6vw5x1f45j73-saxon6_5_3.zip.drv'...
saxon6_5_3.zip> structuredAttrs is enabled
saxon6_5_3.zip> 
saxon6_5_3.zip> trying https://downloads.sourceforge.net/saxon/OldFiles/6.5.3/saxon6_5_3.zip
saxon6_5_3.zip>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
saxon6_5_3.zip>                                  Dload  Upload   Total   Spent    Left  Speed
saxon6_5_3.zip> 100   353 100   353   0     0  1572     0  --:--:-- --:--:-- --:--:--  1568
saxon6_5_3.zip> 100  3045k 100  3045k   0     0  2483k     0   0:00:01  0:00:01 --:--:-- 79101k

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).saxon'`
- **Status**: Exit Code: 0

Package Build Logs
```
this derivation will be built:
  /nix/store/bcpszr276qlx2d95vi9zfrq3fb58dhaz-saxon-6.5.3.drv
building '/nix/store/bcpszr276qlx2d95vi9zfrq3fb58dhaz-saxon-6.5.3.drv'...
saxon> Running phase: unpackPhase
saxon> unpacking source archive /nix/store/xv878fyw5ssnqq1pgac21312k5nhrqib-saxon6_5_3.zip
saxon> source root is .
saxon> setting SOURCE_DATE_EPOCH to timestamp 1060627406 of file "./saxon.jar"
saxon> Running phase: patchPhase
saxon> Running phase: updateAutotoolsGnuConfigScriptsPhase
saxon> Running phase: configurePhase
saxon> no configure script, doing nothing
saxon> Running phase: buildPhase
saxon> no Makefile or custom buildPhase, doing nothing
saxon> Running phase: installPhase
saxon> Running phase: fixupPhase
saxon> shrinking RPATHs of ELF executables and libraries in /nix/store/rbrmy9ralj2f9z14dirzgjps7n651scv-saxon-6.5.3
saxon> checking for references to /build/ in /nix/store/rbrmy9ralj2f9z14dirzgjps7n651scv-saxon-6.5.3...
saxon> patching script interpreter paths in /nix/store/rbrmy9ralj2f9z14dirzgjps7n651scv-saxon-6.5.3
saxon> rewriting symlink /nix/store/rbrmy9ralj2f9z14dirzgjps7n651scv-saxon-6.5.3/bin/saxon-xslt to be relative to /nix/store/rbrmy9ralj2f9z14dirzgjps7n651scv-saxon-6.5.3

```
