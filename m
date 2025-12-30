From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lato: fix URL
Date: Tue, 30 Dec 2025 12:27:10 +0000
Message-ID: <475240.c3699203619@nixpkgs.nixlore.dev>
In-Reply-To: <475240@nixpkgs.nixlore.dev>
References: <475240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475240#issuecomment-3699203619
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #475240
- Attribute: `lato`
- System: `x86_64-linux`

### Step 1: Build `.src`

- **Command**: `nix-build --no-out-link --substituters '' --expr 'with import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }; lato.src'`
- **Status**: Exit Code: 0

src Build Logs
```
this derivation will be built:
  /nix/store/yy1866l7icfmaapc82xpr33ijzprmcr2-source.drv
building '/nix/store/yy1866l7icfmaapc82xpr33ijzprmcr2-source.drv'...
structuredAttrs is enabled

trying https://www.latofonts.com/files/Lato2OFL.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   795 100   795   0     0  1928     0  --:--:-- --:--:-- --:--:--  1924
100  5959k 100  5959k   0     0  5955k     0   0:00:01  0:00:01 --:--:--  5955k
unpacking source archive /build/Lato2OFL.zip
/nix/store/kw9qpbrj22cp4rchpb0bm55jx4ln64y7-source

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).lato'`
- **Status**: Exit Code: 0

Package Build Logs
```
this derivation will be built:
  /nix/store/2syz4i1vryjxrckibqhwiy0zwcrx8f9s-lato-2.0.drv
building '/nix/store/2syz4i1vryjxrckibqhwiy0zwcrx8f9s-lato-2.0.drv'...
lato> Running phase: unpackPhase
lato> unpacking source archive /nix/store/kw9qpbrj22cp4rchpb0bm55jx4ln64y7-source
lato> source root is source
lato> Running phase: patchPhase
lato> Running phase: updateAutotoolsGnuConfigScriptsPhase
lato> Running phase: configurePhase
lato> no configure script, doing nothing
lato> Running phase: buildPhase
lato> no Makefile or custom buildPhase, doing nothing
lato> Running phase: installPhase
lato> Running phase: fixupPhase
lato> shrinking RPATHs of ELF executables and libraries in /nix/store/w2fxs0068j4x3ll4xgaij9vvxw9sgjf1-lato-2.0
lato> checking for references to /build/ in /nix/store/w2fxs0068j4x3ll4xgaij9vvxw9sgjf1-lato-2.0...
lato> patching script interpreter paths in /nix/store/w2fxs0068j4x3ll4xgaij9vvxw9sgjf1-lato-2.0

```
