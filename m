From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux-cssh: update src from 404
Date: Tue, 23 Dec 2025 02:54:12 +0000
Message-ID: <472216.c3684865763@nixpkgs.nixlore.dev>
In-Reply-To: <472216@nixpkgs.nixlore.dev>
References: <472216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472216#issuecomment-3684865763
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #472216
- Attribute: `tmux-cssh`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).tmux-cssh.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/d03wz2rfiikizknl5w6jk1qq9mkyv5yb-source.drv
building '/nix/store/d03wz2rfiikizknl5w6jk1qq9mkyv5yb-source.drv'...
source> structuredAttrs is enabled
source> 
source> trying https://github.com/zinic/tmux-cssh/archive/21750733c5b6fa2fe23b9e50ce69d8564f2f742a.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
source> 100  4840   0  4840   0     0  9526     0  --:--:-- --:--:-- --:--:--  9526
source> unpacking source archive /build/download.tar.gz

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --rebuild --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).tmux-cssh'`
- **Status**: Exit Code: 0

Package Build Logs
```
checking outputs of '/nix/store/94krf0dkwpcdi42y3b44hy3q4kkrflaw-tmux-cssh-unstable-2015-10-15.drv'...
tmux-cssh-unstable> Running phase: unpackPhase
tmux-cssh-unstable> unpacking source archive /nix/store/aa8jx6c1vy17bf7bqdxj6ir5n1f7ayqc-source
tmux-cssh-unstable> source root is source
tmux-cssh-unstable> Running phase: patchPhase
tmux-cssh-unstable> Running phase: updateAutotoolsGnuConfigScriptsPhase
tmux-cssh-unstable> Running phase: configurePhase
tmux-cssh-unstable> no configure script, doing nothing
tmux-cssh-unstable> Running phase: buildPhase
tmux-cssh-unstable> no Makefile or custom buildPhase, doing nothing
tmux-cssh-unstable> Running phase: installPhase
tmux-cssh-unstable> Running phase: fixupPhase
tmux-cssh-unstable> shrinking RPATHs of ELF executables and libraries in /nix/store/l53kar9x8fjrc9x4ijnk13zz7bqqs87s-tmux-cssh-unstable-2015-10-15
tmux-cssh-unstable> checking for references to /build/ in /nix/store/l53kar9x8fjrc9x4ijnk13zz7bqqs87s-tmux-cssh-unstable-2015-10-15...
tmux-cssh-unstable> patching script interpreter paths in /nix/store/l53kar9x8fjrc9x4ijnk13zz7bqqs87s-tmux-cssh-unstable-2015-10-15
tmux-cssh-unstable> /nix/store/l53kar9x8fjrc9x4ijnk13zz7bqqs87s-tmux-cssh-unstable-2015-10-15/bin/.tmux-cssh-wrapped: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
tmux-cssh-unstable> stripping (with command strip and flags -S -p) in  /nix/store/l53kar9x8fjrc9x4ijnk13zz7bqqs87s-tmux-cssh-unstable-2015-10-15/bin

```
