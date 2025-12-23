From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manga-cli: unstable-2022-04-11 -> unstable-2022-02-08
Date: Tue, 23 Dec 2025 02:26:58 +0000
Message-ID: <472789.c3684821503@nixpkgs.nixlore.dev>
In-Reply-To: <472789@nixpkgs.nixlore.dev>
References: <472789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472789#issuecomment-3684821503
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #472789
- Attribute: `manga-cli`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).manga-cli.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/0qafc1fi2hc05sv9mgpclnplbb7lhwsv-source.drv
building '/nix/store/0qafc1fi2hc05sv9mgpclnplbb7lhwsv-source.drv'...
source> structuredAttrs is enabled
source> 
source> trying https://github.com/stl3/manga-cli/archive/75c061f4a3b4fd76c289348fb04a4b4894eb251c.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
source> 100 16991   0 16991   0     0 35882     0  --:--:-- --:--:-- --:--:-- 35882
source> unpacking source archive /build/download.tar.gz

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).manga-cli'`
- **Status**: Exit Code: 0

Package Build Logs
```
this derivation will be built:
  /nix/store/sv9415gm9rpf2v8vwza51n9vxzvh5vpp-manga-cli-unstable-2022-02-08.drv
building '/nix/store/sv9415gm9rpf2v8vwza51n9vxzvh5vpp-manga-cli-unstable-2022-02-08.drv'...
manga-cli-unstable> Running phase: unpackPhase
manga-cli-unstable> unpacking source archive /nix/store/087h655a23dbbf4i6sy051xdy0r24vyl-source
manga-cli-unstable> source root is source
manga-cli-unstable> Running phase: patchPhase
manga-cli-unstable> Running phase: updateAutotoolsGnuConfigScriptsPhase
manga-cli-unstable> Running phase: configurePhase
manga-cli-unstable> no configure script, doing nothing
manga-cli-unstable> Running phase: buildPhase
manga-cli-unstable> no Makefile or custom buildPhase, doing nothing
manga-cli-unstable> Running phase: installPhase
manga-cli-unstable> Running phase: fixupPhase
manga-cli-unstable> shrinking RPATHs of ELF executables and libraries in /nix/store/dbiapgvx7vbw3ma45av6m8nvhk5bh199-manga-cli-unstable-2022-02-08
manga-cli-unstable> checking for references to /build/ in /nix/store/dbiapgvx7vbw3ma45av6m8nvhk5bh199-manga-cli-unstable-2022-02-08...
manga-cli-unstable> patching script interpreter paths in /nix/store/dbiapgvx7vbw3ma45av6m8nvhk5bh199-manga-cli-unstable-2022-02-08
manga-cli-unstable> /nix/store/dbiapgvx7vbw3ma45av6m8nvhk5bh199-manga-cli-unstable-2022-02-08/bin/.manga-cli-wrapped: interpreter directive changed from "#!/bin/bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"

```
