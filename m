From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] barlow: move 404ing src to github
Date: Tue, 23 Dec 2025 02:52:04 +0000
Message-ID: <472748.c3684861402@nixpkgs.nixlore.dev>
In-Reply-To: <472748@nixpkgs.nixlore.dev>
References: <472748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472748#issuecomment-3684861402
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #472748
- Attribute: `barlow`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).barlow.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/d112xzy8jxf76jdfvsg6qm8sz0mbszfp-source.drv
building '/nix/store/d112xzy8jxf76jdfvsg6qm8sz0mbszfp-source.drv'...
source> structuredAttrs is enabled
source> 
source> trying https://github.com/jpt/barlow/archive/refs/tags/1.422.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
source> 100 19849k   0 19849k   0     0 13258k     0  --:--:--  0:00:01 --:--:-- 20376k
source> unpacking source archive /build/download.tar.gz

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).barlow'`
- **Status**: Exit Code: 0

Package Build Logs
```
this derivation will be built:
  /nix/store/m6x6pc3r02b0ajrczs1vq3rc77nvhrr7-barlow-1.422.drv
building '/nix/store/m6x6pc3r02b0ajrczs1vq3rc77nvhrr7-barlow-1.422.drv'...
barlow> Running phase: unpackPhase
barlow> unpacking source archive /nix/store/91dvpxbzcv4dhx2nghh5fsjhmdpiwrkd-source
barlow> source root is source
barlow> Running phase: patchPhase
barlow> Running phase: updateAutotoolsGnuConfigScriptsPhase
barlow> Running phase: configurePhase
barlow> no configure script, doing nothing
barlow> Running phase: buildPhase
barlow> no Makefile or custom buildPhase, doing nothing
barlow> Running phase: installPhase
barlow> Running phase: fixupPhase
barlow> shrinking RPATHs of ELF executables and libraries in /nix/store/r5kaj1a7k1ahmnc6plv9b5ivr2ifzmjd-barlow-1.422
barlow> checking for references to /build/ in /nix/store/r5kaj1a7k1ahmnc6plv9b5ivr2ifzmjd-barlow-1.422...
barlow> patching script interpreter paths in /nix/store/r5kaj1a7k1ahmnc6plv9b5ivr2ifzmjd-barlow-1.422

```
