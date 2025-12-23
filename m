From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bdf2psf: 1.240 -> 1.244
Date: Tue, 23 Dec 2025 02:52:19 +0000
Message-ID: <472747.c3684861808@nixpkgs.nixlore.dev>
In-Reply-To: <472747@nixpkgs.nixlore.dev>
References: <472747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472747#issuecomment-3684861808
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #472747
- Attribute: `bdf2psf`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).bdf2psf.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/q9d5h910cyyl1s9fgyp5x3wfckivv5ij-bdf2psf_1.244_all.deb.drv
building '/nix/store/q9d5h910cyyl1s9fgyp5x3wfckivv5ij-bdf2psf_1.244_all.deb.drv'...
bdf2psf_1.244_all.deb> structuredAttrs is enabled
bdf2psf_1.244_all.deb> 
bdf2psf_1.244_all.deb> trying https://httpredir.debian.org/debian/pool/main/c/console-setup/bdf2psf_1.244_all.deb
bdf2psf_1.244_all.deb>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
bdf2psf_1.244_all.deb>                                  Dload  Upload   Total   Spent    Left  Speed
bdf2psf_1.244_all.deb> 100 31296 100 31296   0     0 223856     0  --:--:-- --:--:-- --:--:-- 225151

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --rebuild --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).bdf2psf'`
- **Status**: Exit Code: 0

Package Build Logs
```
checking outputs of '/nix/store/89w66ri69w50vvcj87235vansfakzddd-bdf2psf-1.244.drv'...
bdf2psf> Running phase: unpackPhase
bdf2psf> unpacking source archive /nix/store/s43sk1h1l2bk4fca72w2v0f9jijs2s43-bdf2psf_1.244_all.deb
bdf2psf> source root is root
bdf2psf> setting SOURCE_DATE_EPOCH to timestamp 1761465170 of file "root/usr/share/man/man1/bdf2psf.1.gz"
bdf2psf> Running phase: patchPhase
bdf2psf> Running phase: updateAutotoolsGnuConfigScriptsPhase
bdf2psf> Running phase: installPhase
bdf2psf> substituteStream() in derivation bdf2psf-1.244: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'usr/bin/bdf2psf')
bdf2psf> Running phase: fixupPhase
bdf2psf> shrinking RPATHs of ELF executables and libraries in /nix/store/0qkrskvk1g45f289vbz1g1g0zad3sxg6-bdf2psf-1.244
bdf2psf> checking for references to /build/ in /nix/store/0qkrskvk1g45f289vbz1g1g0zad3sxg6-bdf2psf-1.244...
bdf2psf> gzipping man pages under /nix/store/0qkrskvk1g45f289vbz1g1g0zad3sxg6-bdf2psf-1.244/share/man/

```
