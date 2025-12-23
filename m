From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mop: 1.0.0 -> 0-unstable-2025-12-20
Date: Tue, 23 Dec 2025 02:26:22 +0000
Message-ID: <472797.c3684820712@nixpkgs.nixlore.dev>
In-Reply-To: <472797@nixpkgs.nixlore.dev>
References: <472797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472797#issuecomment-3684820712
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
source> 100 27564   0 27564   0     0 52166     0  --:--:-- --:--:-- --:--:-- 52166
source> unpacking source archive /build/download.tar.gz

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).mop'`
- **Status**: Exit Code: 0

Package Build Logs
```
this derivation will be built:
  /nix/store/44rsf7fjpbvcly6nrmwqgcmqx4j4r6gy-mop-unstable-2025-12-20.drv
building '/nix/store/44rsf7fjpbvcly6nrmwqgcmqx4j4r6gy-mop-unstable-2025-12-20.drv'...
mop-unstable> Running phase: unpackPhase
mop-unstable> unpacking source archive /nix/store/gyfc139y6lrq0s5jp22y9lld2nr32k6a-source
mop-unstable> source root is source
mop-unstable> Running phase: patchPhase
mop-unstable> Running phase: updateAutotoolsGnuConfigScriptsPhase
mop-unstable> Running phase: configurePhase
mop-unstable> Running phase: buildPhase
mop-unstable> Building subPackage .
mop-unstable> Building subPackage ./cmd/mop
mop-unstable> Running phase: checkPhase
mop-unstable> Running phase: installPhase
mop-unstable> Running phase: fixupPhase
mop-unstable> shrinking RPATHs of ELF executables and libraries in /nix/store/zijlv2xg3h3qfvb04669rjrrj27x0h1a-mop-unstable-2025-12-20
mop-unstable> shrinking /nix/store/zijlv2xg3h3qfvb04669rjrrj27x0h1a-mop-unstable-2025-12-20/bin/mop
mop-unstable> checking for references to /build/ in /nix/store/zijlv2xg3h3qfvb04669rjrrj27x0h1a-mop-unstable-2025-12-20...
mop-unstable> patching script interpreter paths in /nix/store/zijlv2xg3h3qfvb04669rjrrj27x0h1a-mop-unstable-2025-12-20
mop-unstable> stripping (with command strip and flags -S -p) in  /nix/store/zijlv2xg3h3qfvb04669rjrrj27x0h1a-mop-unstable-2025-12-20/bin

```
