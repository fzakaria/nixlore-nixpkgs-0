From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pell: change rev which does not exist
Date: Tue, 23 Dec 2025 02:55:32 +0000
Message-ID: <471880.c3684867783@nixpkgs.nixlore.dev>
In-Reply-To: <471880@nixpkgs.nixlore.dev>
References: <471880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471880#issuecomment-3684867783
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #471880
- Attribute: `pell`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).pell.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/5j9wp0m53fka75n82g1b9h1ws67qm0ih-source.drv
building '/nix/store/5j9wp0m53fka75n82g1b9h1ws67qm0ih-source.drv'...
source> structuredAttrs is enabled
source> 
source> trying https://github.com/ebzzry/pell/archive/3b8a9a59c4a8671705805edb7be7c35b1654971f.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
source> 100 23301   0 23301   0     0 46356     0  --:--:-- --:--:-- --:--:-- 176522
source> unpacking source archive /build/download.tar.gz

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --rebuild --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).pell'`
- **Status**: Exit Code: 0

Package Build Logs
```
checking outputs of '/nix/store/lbahkbd3wcibd11c9djxr079s84fjd36-pell-0.0.4.drv'...
pell> Running phase: unpackPhase
pell> unpacking source archive /nix/store/xss2ryxv6kvayj3y66dnpcm0nb6hxj4b-source
pell> source root is source
pell> Running phase: patchPhase
pell> Running phase: updateAutotoolsGnuConfigScriptsPhase
pell> Running phase: configurePhase
pell> no configure script, doing nothing
pell> Running phase: installPhase
pell> Running phase: fixupPhase
pell> shrinking RPATHs of ELF executables and libraries in /nix/store/hja08r10267x9wx38al8gz35msghfcgv-pell-0.0.4
pell> checking for references to /build/ in /nix/store/hja08r10267x9wx38al8gz35msghfcgv-pell-0.0.4...
pell> patching script interpreter paths in /nix/store/hja08r10267x9wx38al8gz35msghfcgv-pell-0.0.4
pell> /nix/store/hja08r10267x9wx38al8gz35msghfcgv-pell-0.0.4/bin/pell: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
pell> stripping (with command strip and flags -S -p) in  /nix/store/hja08r10267x9wx38al8gz35msghfcgv-pell-0.0.4/bin
pell> substituteStream() in derivation pell-0.0.4: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file '/nix/store/hja08r10267x9wx38al8gz35msghfcgv-pell-0.0.4/bin/pell')

```
