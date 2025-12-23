From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] norwester-font: fix src and homepage 404
Date: Tue, 23 Dec 2025 02:52:34 +0000
Message-ID: <472744.c3684862298@nixpkgs.nixlore.dev>
In-Reply-To: <472744@nixpkgs.nixlore.dev>
References: <472744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472744#issuecomment-3684862298
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #472744
- Attribute: `norwester-font`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).norwester-font.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/4zlij8yrpr4gipqw1irslg9wglbk87s6-source.drv
building '/nix/store/4zlij8yrpr4gipqw1irslg9wglbk87s6-source.drv'...
source> structuredAttrs is enabled
source> 
source> trying https://jamiewilson.github.io/norwester/assets/norwester.zip
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source> 100 55726 100 55726   0     0 224296     0  --:--:-- --:--:-- --:--:-- 224701
source> unpacking source archive /build/norwester.zip

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --rebuild --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).norwester-font'`
- **Status**: Exit Code: 0

Package Build Logs
```
checking outputs of '/nix/store/5py3b8lvm35rmkk4k1mmkvmyfy5lv3pf-norwester-1.2.drv'...
norwester> Running phase: unpackPhase
norwester> unpacking source archive /nix/store/2armdmx4gjvn29lkaqdj3lq1qqz40zic-source
norwester> source root is source
norwester> Running phase: patchPhase
norwester> Running phase: updateAutotoolsGnuConfigScriptsPhase
norwester> Running phase: configurePhase
norwester> no configure script, doing nothing
norwester> Running phase: buildPhase
norwester> no Makefile or custom buildPhase, doing nothing
norwester> Running phase: installPhase
norwester> Running phase: fixupPhase
norwester> shrinking RPATHs of ELF executables and libraries in /nix/store/7hj27nacs2z30f1klk304v5z1zs1ssz0-norwester-1.2
norwester> checking for references to /build/ in /nix/store/7hj27nacs2z30f1klk304v5z1zs1ssz0-norwester-1.2...
norwester> patching script interpreter paths in /nix/store/7hj27nacs2z30f1klk304v5z1zs1ssz0-norwester-1.2

```
