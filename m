From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] office-code-pro: update src to not 404
Date: Tue, 23 Dec 2025 00:50:51 +0000
Message-ID: <472844.c3684670089@nixpkgs.nixlore.dev>
In-Reply-To: <472844@nixpkgs.nixlore.dev>
References: <472844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472844#issuecomment-3684670089
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #472844
- Attribute: `office-code-pro`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).office-code-pro.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/4h2gphpkx214qi14szqdqwhlgqd558iv-source.drv
building '/nix/store/4h2gphpkx214qi14szqdqwhlgqd558iv-source.drv'...
source> structuredAttrs is enabled
source> 
source> trying https://github.com/phooky/Office-Code-Pro/archive/1.004.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
source> 100  2842k 100  2842k   0     0  4753k     0  --:--:-- --:--:-- --:--:-- 11104k
source> unpacking source archive /build/download.tar.gz

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --rebuild --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).office-code-pro'`
- **Status**: Exit Code: 0

Package Build Logs
```
checking outputs of '/nix/store/9db58sd5cbm1qwvwi2nc8b2r6w6m42z4-office-code-pro-1.004.drv'...
office-code-pro> Running phase: unpackPhase
office-code-pro> unpacking source archive /nix/store/08sq20ljdwvf669v1hsgwx640zb84i4a-source
office-code-pro> source root is source
office-code-pro> Running phase: patchPhase
office-code-pro> Running phase: updateAutotoolsGnuConfigScriptsPhase
office-code-pro> Running phase: configurePhase
office-code-pro> no configure script, doing nothing
office-code-pro> Running phase: buildPhase
office-code-pro> no Makefile or custom buildPhase, doing nothing
office-code-pro> Running phase: installPhase
office-code-pro> Running phase: fixupPhase
office-code-pro> shrinking RPATHs of ELF executables and libraries in /nix/store/fqz4z0hglxxdqcxk4jq8n24d2hivxjpi-office-code-pro-1.004
office-code-pro> checking for references to /build/ in /nix/store/fqz4z0hglxxdqcxk4jq8n24d2hivxjpi-office-code-pro-1.004...
office-code-pro> patching script interpreter paths in /nix/store/fqz4z0hglxxdqcxk4jq8n24d2hivxjpi-office-code-pro-1.004

```
