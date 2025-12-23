From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] attemptoClex: 5133afe -> 6.5-090528
Date: Tue, 23 Dec 2025 02:28:19 +0000
Message-ID: <472753.c3684823210@nixpkgs.nixlore.dev>
In-Reply-To: <472753@nixpkgs.nixlore.dev>
References: <472753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472753#issuecomment-3684823210
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #472753
- Attribute: `attemptoClex`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).attemptoClex.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/cx1mlh47a7fy6437mdpn38lk7rnvg8qg-source.drv
building '/nix/store/cx1mlh47a7fy6437mdpn38lk7rnvg8qg-source.drv'...
source> structuredAttrs is enabled
source> 
source> trying https://github.com/Attempto/Clex/archive/refs/tags/6.5-090528.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
source> 100 647107   0 647107   0     0 98302     0  --:--:--  0:00:06 --:--:-- 154551
source> unpacking source archive /build/download.tar.gz

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).attemptoClex'`
- **Status**: Exit Code: 0

Package Build Logs
```
this derivation will be built:
  /nix/store/ca11zh075r0yz912dw25b5rk6alb2dly-attempto-clex-6.5-090528.drv
building '/nix/store/ca11zh075r0yz912dw25b5rk6alb2dly-attempto-clex-6.5-090528.drv'...
attempto-clex> Running phase: unpackPhase
attempto-clex> unpacking source archive /nix/store/wjb2i8ijx37xcpkxabhkj8bf7l797c9f-source
attempto-clex> source root is source
attempto-clex> Running phase: patchPhase
attempto-clex> Running phase: updateAutotoolsGnuConfigScriptsPhase
attempto-clex> Running phase: configurePhase
attempto-clex> no configure script, doing nothing
attempto-clex> Running phase: buildPhase
attempto-clex> no Makefile or custom buildPhase, doing nothing
attempto-clex> Running phase: installPhase
attempto-clex> Running phase: fixupPhase
attempto-clex> shrinking RPATHs of ELF executables and libraries in /nix/store/11sfwk0a35nwgd4yckrlrwpaidq8sncj-attempto-clex-6.5-090528
attempto-clex> checking for references to /build/ in /nix/store/11sfwk0a35nwgd4yckrlrwpaidq8sncj-attempto-clex-6.5-090528...
attempto-clex> patching script interpreter paths in /nix/store/11sfwk0a35nwgd4yckrlrwpaidq8sncj-attempto-clex-6.5-090528

```
