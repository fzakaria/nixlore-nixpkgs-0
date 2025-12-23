From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snitch: init at 0.1.9
Date: Tue, 23 Dec 2025 18:15:38 +0000
Message-ID: <473592.c3687536661@nixpkgs.nixlore.dev>
In-Reply-To: <473592@nixpkgs.nixlore.dev>
References: <473592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473592#issuecomment-3687536661
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #473592
- Attribute: `snitch`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).snitch.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/qixb4s11vlwbvz1pv6wwm916h9h48zmm-source.drv
building '/nix/store/qixb4s11vlwbvz1pv6wwm916h9h48zmm-source.drv'...
source> structuredAttrs is enabled
source> 
source> trying https://github.com/karol-broda/snitch/archive/v0.1.9.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
source> 100  1584k   0  1584k   0     0  2853k     0  --:--:-- --:--:-- --:--:--  2853k
source> unpacking source archive /build/download.tar.gz

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).snitch'`
- **Status**: Exit Code: 0

Package Build Logs
```
this derivation will be built:
  /nix/store/ndl2lgcnr10grc17fgc88p33hk1lr1yx-snitch-0.1.9.drv
building '/nix/store/ndl2lgcnr10grc17fgc88p33hk1lr1yx-snitch-0.1.9.drv'...
snitch> Running phase: unpackPhase
snitch> unpacking source archive /nix/store/jbrpbx9k4nc65hrl7gc14n551znx8hyf-source
snitch> source root is source
snitch> Running phase: patchPhase
snitch> Running phase: updateAutotoolsGnuConfigScriptsPhase
snitch> Running phase: configurePhase
snitch> Running phase: buildPhase
snitch> Building subPackage .
snitch> Building subPackage ./cmd
snitch> Building subPackage ./internal/collector
snitch> Building subPackage ./internal/color
snitch> Building subPackage ./internal/config
snitch> Building subPackage ./internal/resolver
snitch> Building subPackage ./internal/testutil
snitch> Building subPackage ./internal/theme
snitch> Building subPackage ./internal/tui
snitch> Running phase: checkPhase
snitch> ok      github.com/karol-broda/snitch/cmd       1.265s
snitch> ok      github.com/karol-broda/snitch/internal/collector        0.015s
snitch> ok      github.com/karol-broda/snitch/internal/color    0.002s
snitch> ok      github.com/karol-broda/snitch/internal/tui      0.004s
snitch> Running phase: installPhase
snitch> Running phase: fixupPhase
snitch> shrinking RPATHs of ELF executables and libraries in /nix/store/cnz2sry9rjgd5bcig7sgyv97a6i9c8z4-snitch-0.1.9
snitch> shrinking /nix/store/cnz2sry9rjgd5bcig7sgyv97a6i9c8z4-snitch-0.1.9/bin/snitch
snitch> patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
snitch> checking for references to /build/ in /nix/store/cnz2sry9rjgd5bcig7sgyv97a6i9c8z4-snitch-0.1.9...
snitch> patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
snitch> patching script interpreter paths in /nix/store/cnz2sry9rjgd5bcig7sgyv97a6i9c8z4-snitch-0.1.9
snitch> stripping (with command strip and flags -S -p) in  /nix/store/cnz2sry9rjgd5bcig7sgyv97a6i9c8z4-snitch-0.1.9/bin

```
