From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gen-oath-safe: change 404 src to point to sourcehut
Date: Tue, 23 Dec 2025 02:50:31 +0000
Message-ID: <472882.c3684859097@nixpkgs.nixlore.dev>
In-Reply-To: <472882@nixpkgs.nixlore.dev>
References: <472882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472882#issuecomment-3684859097
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #472882
- Attribute: `gen-oath-safe`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).gen-oath-safe.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/m7rawx6xxp2djmz3pw9ir78l0dhikkyl-source.drv
building '/nix/store/m7rawx6xxp2djmz3pw9ir78l0dhikkyl-source.drv'...
source> structuredAttrs is enabled
source> 
source> trying https://git.sr.ht/~mcepl/gen-oath-safe/archive/0.11.0.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source> 100  2504   0  2504   0     0  4536     0  --:--:-- --:--:-- --:--:--  4536
source> unpacking source archive /build/0.11.0.tar.gz

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --rebuild --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).gen-oath-safe'`
- **Status**: Exit Code: 0

Package Build Logs
```
checking outputs of '/nix/store/m7fv007a2zqml7rrsghcg4b0vj13ayj1-gen-oath-safe-0.11.0.drv'...
gen-oath-safe> Running phase: unpackPhase
gen-oath-safe> unpacking source archive /nix/store/syqfvyrj7yhq2k6w8dpzkfi6mhizd1q7-source
gen-oath-safe> source root is source
gen-oath-safe> Running phase: patchPhase
gen-oath-safe> Running phase: updateAutotoolsGnuConfigScriptsPhase
gen-oath-safe> Running phase: configurePhase
gen-oath-safe> no configure script, doing nothing
gen-oath-safe> Running phase: installPhase
gen-oath-safe> Running phase: fixupPhase
gen-oath-safe> shrinking RPATHs of ELF executables and libraries in /nix/store/m94y6as0i011rhccp4q3w17gf6f8sjgk-gen-oath-safe-0.11.0
gen-oath-safe> checking for references to /build/ in /nix/store/m94y6as0i011rhccp4q3w17gf6f8sjgk-gen-oath-safe-0.11.0...
gen-oath-safe> patching script interpreter paths in /nix/store/m94y6as0i011rhccp4q3w17gf6f8sjgk-gen-oath-safe-0.11.0
gen-oath-safe> /nix/store/m94y6as0i011rhccp4q3w17gf6f8sjgk-gen-oath-safe-0.11.0/bin/.gen-oath-safe-wrapped: interpreter directive changed from "#!/bin/bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
gen-oath-safe> stripping (with command strip and flags -S -p) in  /nix/store/m94y6as0i011rhccp4q3w17gf6f8sjgk-gen-oath-safe-0.11.0/bin

```
