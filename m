From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ios-safari-remote-debug: switch src to fetchgit
Date: Tue, 23 Dec 2025 00:31:20 +0000
Message-ID: <473105.c3684639336@nixpkgs.nixlore.dev>
In-Reply-To: <473105@nixpkgs.nixlore.dev>
References: <473105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473105#issuecomment-3684639336
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #473105
- Attribute: `ios-safari-remote-debug`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).ios-safari-remote-debug.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/v7f93bay9fgyli45qqwnz5pdjjasc5sg-ios-safari-remote-debug-b3c6987.drv
building '/nix/store/v7f93bay9fgyli45qqwnz5pdjjasc5sg-ios-safari-remote-debug-b3c6987.drv'...
ios-safari-remote-debug-b3c6987> structuredAttrs is enabled
ios-safari-remote-debug-b3c6987> exporting https://git.gay/besties/ios-safari-remote-debug.git (rev b3c69873997c08fce83c48a5ab42f5a2354efdf2) into /nix/store/6bgyqq3mk3gvsqy8d8s05a2xl6k34w18-ios-safari-remote-debug-b3c6987
ios-safari-remote-debug-b3c6987> Initialized empty Git repository in /nix/store/6bgyqq3mk3gvsqy8d8s05a2xl6k34w18-ios-safari-remote-debug-b3c6987/.git/
ios-safari-remote-debug-b3c6987> remote: Enumerating objects: 23, done.
ios-safari-remote-debug-b3c6987> remote: Counting objects: 100% (23/23), done.
ios-safari-remote-debug-b3c6987> remote: Compressing objects: 100% (20/20), done.
ios-safari-remote-debug-b3c6987> remote: Total 23 (delta 0), reused 21 (delta 0), pack-reused 0 (from 0)
ios-safari-remote-debug-b3c6987> Unpacking objects: 100% (23/23), 867.99 KiB | 1.62 MiB/s, done.
ios-safari-remote-debug-b3c6987> From https://git.gay/besties/ios-safari-remote-debug
ios-safari-remote-debug-b3c6987>  * branch            b3c69873997c08fce83c48a5ab42f5a2354efdf2 -> FETCH_HEAD
ios-safari-remote-debug-b3c6987> Switched to a new branch 'fetchgit'
ios-safari-remote-debug-b3c6987> removing `.git'...

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).ios-safari-remote-debug'`
- **Status**: Exit Code: 0

Package Build Logs
```
this derivation will be built:
  /nix/store/va4h53iaxl6hwsizwjrhmh3jcfggrn0m-ios-safari-remote-debug-unstable-2024-09-09.drv
building '/nix/store/va4h53iaxl6hwsizwjrhmh3jcfggrn0m-ios-safari-remote-debug-unstable-2024-09-09.drv'...
ios-safari-remote-debug-unstable> Running phase: unpackPhase
ios-safari-remote-debug-unstable> unpacking source archive /nix/store/6bgyqq3mk3gvsqy8d8s05a2xl6k34w18-ios-safari-remote-debug-b3c6987
ios-safari-remote-debug-unstable> source root is ios-safari-remote-debug-b3c6987
ios-safari-remote-debug-unstable> Running phase: patchPhase
ios-safari-remote-debug-unstable> applying patch /nix/store/0x0smpn6pbsxbpbp0sn4y5037wcf1xr9-add-permissions-to-the-output-directory.patch
ios-safari-remote-debug-unstable> patching file build/build.go
ios-safari-remote-debug-unstable> Running phase: updateAutotoolsGnuConfigScriptsPhase
ios-safari-remote-debug-unstable> Running phase: configurePhase
ios-safari-remote-debug-unstable> Running phase: buildPhase
ios-safari-remote-debug-unstable> Building subPackage .
ios-safari-remote-debug-unstable> Building subPackage ./build
ios-safari-remote-debug-unstable> Building subPackage ./server
ios-safari-remote-debug-unstable> Running phase: checkPhase
ios-safari-remote-debug-unstable> Running phase: installPhase
ios-safari-remote-debug-unstable> Running phase: fixupPhase
ios-safari-remote-debug-unstable> shrinking RPATHs of ELF executables and libraries in /nix/store/9asr383cpc1dhfb10989d1a9gjrafscw-ios-safari-remote-debug-unstable-2024-09-09
ios-safari-remote-debug-unstable> shrinking /nix/store/9asr383cpc1dhfb10989d1a9gjrafscw-ios-safari-remote-debug-unstable-2024-09-09/bin/ios-safari-remote-debug
ios-safari-remote-debug-unstable> checking for references to /build/ in /nix/store/9asr383cpc1dhfb10989d1a9gjrafscw-ios-safari-remote-debug-unstable-2024-09-09...
ios-safari-remote-debug-unstable> patching script interpreter paths in /nix/store/9asr383cpc1dhfb10989d1a9gjrafscw-ios-safari-remote-debug-unstable-2024-09-09
ios-safari-remote-debug-unstable> stripping (with command strip and flags -S -p) in  /nix/store/9asr383cpc1dhfb10989d1a9gjrafscw-ios-safari-remote-debug-unstable-2024-09-09/bin

```
