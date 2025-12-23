From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r2mod_cli: 1.3.3.1 -> 1.3.3
Date: Tue, 23 Dec 2025 02:45:19 +0000
Message-ID: <473111.c3684850527@nixpkgs.nixlore.dev>
In-Reply-To: <473111@nixpkgs.nixlore.dev>
References: <473111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473111#issuecomment-3684850527
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #473111
- Attribute: `r2mod_cli`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).r2mod_cli.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/26bzqz4vmsz4ykkqj1ski49iqlidfflr-source.drv
building '/nix/store/26bzqz4vmsz4ykkqj1ski49iqlidfflr-source.drv'...
source> structuredAttrs is enabled
source> 
source> trying https://thunderstore.io/package/download/Foldex/r2mod_cli/1.3.3/
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
source> 100 34418 100 34418   0     0 71704     0  --:--:-- --:--:-- --:--:-- 71704
source> unpacking source archive /build/download.zip

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).r2mod_cli'`
- **Status**: Exit Code: 0

Package Build Logs
```
this derivation will be built:
  /nix/store/73jymr9ryq88833w6bpnxyrq8qnrm9wp-r2mod_cli-1.3.3.drv
building '/nix/store/73jymr9ryq88833w6bpnxyrq8qnrm9wp-r2mod_cli-1.3.3.drv'...
r2mod_cli> Running phase: unpackPhase
r2mod_cli> unpacking source archive /nix/store/6mf1br25zg4qahwzax0rrzb7bcnkacg0-source
r2mod_cli> source root is source
r2mod_cli> Running phase: patchPhase
r2mod_cli> Running phase: updateAutotoolsGnuConfigScriptsPhase
r2mod_cli> Running phase: configurePhase
r2mod_cli> no configure script, doing nothing
r2mod_cli> Running phase: buildPhase
r2mod_cli> build flags: SHELL=/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash DESTDIR= PREFIX=\$\(out\)
r2mod_cli> install -D -m 755 r2mod "/nix/store/nxppb97skqis0y1y0a6ywq1zj1nx0b4f-r2mod_cli-1.3.3/bin/r2mod"
r2mod_cli> install -D -m 644 "completions/bash/r2mod.sh" "/nix/store/nxppb97skqis0y1y0a6ywq1zj1nx0b4f-r2mod_cli-1.3.3/share/bash-completion/completions/r2mod"
r2mod_cli> install -D -m 644 "completions/zsh/_r2mod" "/nix/store/nxppb97skqis0y1y0a6ywq1zj1nx0b4f-r2mod_cli-1.3.3/share/zsh/site-functions/_r2mod"
r2mod_cli> Running phase: installPhase
r2mod_cli> install flags: SHELL=/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash DESTDIR= PREFIX=\$\(out\) install
r2mod_cli> install -D -m 755 r2mod "/nix/store/nxppb97skqis0y1y0a6ywq1zj1nx0b4f-r2mod_cli-1.3.3/bin/r2mod"
r2mod_cli> install -D -m 644 "completions/bash/r2mod.sh" "/nix/store/nxppb97skqis0y1y0a6ywq1zj1nx0b4f-r2mod_cli-1.3.3/share/bash-completion/completions/r2mod"
r2mod_cli> install -D -m 644 "completions/zsh/_r2mod" "/nix/store/nxppb97skqis0y1y0a6ywq1zj1nx0b4f-r2mod_cli-1.3.3/share/zsh/site-functions/_r2mod"
r2mod_cli> Running phase: fixupPhase
r2mod_cli> shrinking RPATHs of ELF executables and libraries in /nix/store/nxppb97skqis0y1y0a6ywq1zj1nx0b4f-r2mod_cli-1.3.3
r2mod_cli> checking for references to /build/ in /nix/store/nxppb97skqis0y1y0a6ywq1zj1nx0b4f-r2mod_cli-1.3.3...
r2mod_cli> patching script interpreter paths in /nix/store/nxppb97skqis0y1y0a6ywq1zj1nx0b4f-r2mod_cli-1.3.3
r2mod_cli> /nix/store/nxppb97skqis0y1y0a6ywq1zj1nx0b4f-r2mod_cli-1.3.3/bin/.r2mod-wrapped: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/35yc81pz0q5yba14lxhn5r3jx5yg6c3l-bash-interactive-5.3p3/bin/bash"
r2mod_cli> stripping (with command strip and flags -S -p) in  /nix/store/nxppb97skqis0y1y0a6ywq1zj1nx0b4f-r2mod_cli-1.3.3/bin

```
