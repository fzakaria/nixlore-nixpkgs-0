From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mop: 1.0.0 -> 0-unstable-2025-12-20
Date: Sat, 27 Dec 2025 02:56:53 +0000
Message-ID: <472797.c3693599779@nixpkgs.nixlore.dev>
In-Reply-To: <472797@nixpkgs.nixlore.dev>
References: <472797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472797#issuecomment-3693599779
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #472797
- Attribute: `mop`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).mop.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/qqxpi6hd6xfdvhq3czf7skpgnnblkmfx-source.drv
building '/nix/store/qqxpi6hd6xfdvhq3czf7skpgnnblkmfx-source.drv'...
source> structuredAttrs is enabled
source> 
source> trying https://github.com/mop-tracker/mop/archive/64f37500a195d9c4e01eb3a97199b00515e9fd7a.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
source> 100 27564   0 27564   0     0 57494     0  --:--:-- --:--:-- --:--:-- 57494
source> unpacking source archive /build/download.tar.gz

```
### Step 2: Build goModules (`.goModules`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).mop.goModules'`
- **Status**: Exit Code: 0

goModules Build Logs
```
this derivation will be built:
  /nix/store/xq1xi9p1xdc4p6vh93rzis101d7j7n6z-mop-0-unstable-2025-12-20-go-modules.drv
building '/nix/store/xq1xi9p1xdc4p6vh93rzis101d7j7n6z-mop-0-unstable-2025-12-20-go-modules.drv'...
mop> Running phase: unpackPhase
mop> unpacking source archive /nix/store/gyfc139y6lrq0s5jp22y9lld2nr32k6a-source
mop> source root is source
mop> Running phase: patchPhase
mop> Running phase: updateAutotoolsGnuConfigScriptsPhase
mop> Running phase: configurePhase
mop> Running phase: buildPhase
mop> go: downloading github.com/nsf/termbox-go v1.1.1
mop> go: downloading github.com/eiannone/keyboard v0.0.0-20200508000154-caf4b762e807
mop> go: downloading github.com/Knetic/govaluate v3.0.0+incompatible
mop> go: downloading golang.org/x/sys v0.1.0
mop> go: downloading github.com/mattn/go-runewidth v0.0.13
mop> go: downloading github.com/rivo/uniseg v0.2.0
mop> Running phase: installPhase

```
### Step 3: Build Package

- **Command**: `nix build --print-build-logs --no-link --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).mop'`
- **Status**: Exit Code: 0

Package Build Logs
```
this derivation will be built:
  /nix/store/bn1546ybcf82dy31a6qzy11mhmsz5hnb-mop-0-unstable-2025-12-20.drv
building '/nix/store/bn1546ybcf82dy31a6qzy11mhmsz5hnb-mop-0-unstable-2025-12-20.drv'...
mop> Running phase: unpackPhase
mop> unpacking source archive /nix/store/gyfc139y6lrq0s5jp22y9lld2nr32k6a-source
mop> source root is source
mop> Running phase: patchPhase
mop> Running phase: updateAutotoolsGnuConfigScriptsPhase
mop> Running phase: configurePhase
mop> Running phase: buildPhase
mop> Building subPackage .
mop> Building subPackage ./cmd/mop
mop> Running phase: checkPhase
mop> Running phase: installPhase
mop> Running phase: fixupPhase
mop> shrinking RPATHs of ELF executables and libraries in /nix/store/k5f2wv58dy13qq1dhfhi8azvrjhzqx9f-mop-0-unstable-2025-12-20
mop> shrinking /nix/store/k5f2wv58dy13qq1dhfhi8azvrjhzqx9f-mop-0-unstable-2025-12-20/bin/mop
mop> checking for references to /build/ in /nix/store/k5f2wv58dy13qq1dhfhi8azvrjhzqx9f-mop-0-unstable-2025-12-20...
mop> patching script interpreter paths in /nix/store/k5f2wv58dy13qq1dhfhi8azvrjhzqx9f-mop-0-unstable-2025-12-20
mop> stripping (with command strip and flags -S -p) in  /nix/store/k5f2wv58dy13qq1dhfhi8azvrjhzqx9f-mop-0-unstable-2025-12-20/bin

```
