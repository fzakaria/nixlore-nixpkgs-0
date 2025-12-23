From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chalk: 1.29.4 -> 1.34.9
Date: Tue, 23 Dec 2025 02:29:00 +0000
Message-ID: <472450.c3684824052@nixpkgs.nixlore.dev>
In-Reply-To: <472450@nixpkgs.nixlore.dev>
References: <472450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472450#issuecomment-3684824052
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #472450
- Attribute: `chalk`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).chalk.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/bl57zaa72dr44rk9v6c358rg3nck4lqx-v1.34.9.drv
building '/nix/store/bl57zaa72dr44rk9v6c358rg3nck4lqx-v1.34.9.drv'...
v1.34.9> structuredAttrs is enabled
v1.34.9> 
v1.34.9> trying https://api.chalk.ai/v1/install/Linux/x86_64/v1.34.9
v1.34.9>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
v1.34.9>                                  Dload  Upload   Total   Spent    Left  Speed
v1.34.9>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
v1.34.9> 100 64760k   0 64760k   0     0 41021k     0  --:--:--  0:00:01 --:--:-- 70456k

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --rebuild --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).chalk'`
- **Status**: Exit Code: 0

Package Build Logs
```
checking outputs of '/nix/store/d2mfk8jwlhw827v2qcma0px6j4k3lixc-chalk-1.34.9.drv'...
chalk> Running phase: patchPhase
chalk> Running phase: updateAutotoolsGnuConfigScriptsPhase
chalk> Running phase: configurePhase
chalk> no configure script, doing nothing
chalk> Running phase: buildPhase
chalk> no Makefile or custom buildPhase, doing nothing
chalk> Running phase: installPhase
chalk> Running phase: fixupPhase
chalk> shrinking RPATHs of ELF executables and libraries in /nix/store/32fzvx8dhk9hcgn67z9m5yh8bvzj9pxw-chalk-1.34.9
chalk> shrinking /nix/store/32fzvx8dhk9hcgn67z9m5yh8bvzj9pxw-chalk-1.34.9/bin/chalk
chalk> patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
chalk> checking for references to /build/ in /nix/store/32fzvx8dhk9hcgn67z9m5yh8bvzj9pxw-chalk-1.34.9...
chalk> patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
chalk> patching script interpreter paths in /nix/store/32fzvx8dhk9hcgn67z9m5yh8bvzj9pxw-chalk-1.34.9
chalk> stripping (with command strip and flags -S -p) in  /nix/store/32fzvx8dhk9hcgn67z9m5yh8bvzj9pxw-chalk-1.34.9/bin

```
