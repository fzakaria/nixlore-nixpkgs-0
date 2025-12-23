From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kzipmix: fix 404 url
Date: Tue, 23 Dec 2025 02:48:58 +0000
Message-ID: <473015.c3684857016@nixpkgs.nixlore.dev>
In-Reply-To: <473015@nixpkgs.nixlore.dev>
References: <473015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473015#issuecomment-3684857016
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #473015
- Attribute: `kzipmix`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).kzipmix.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/5ypjgkilmmq7x5bg66d38x369gjnys45-kzipmix-20200115-linux.tar.gz.drv
building '/nix/store/5ypjgkilmmq7x5bg66d38x369gjnys45-kzipmix-20200115-linux.tar.gz.drv'...
kzipmix> structuredAttrs is enabled
kzipmix> 
kzipmix> trying https://www.jonof.id.au/files/kenutils/kzipmix-20200115-linux.tar.gz
kzipmix>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
kzipmix>                                  Dload  Upload   Total   Spent    Left  Speed
kzipmix> 100 98606 100 98606   0     0 56348     0   0:00:01  0:00:01 --:--:-- 56346

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --rebuild --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).kzipmix'`
- **Status**: Exit Code: 0

Package Build Logs
```
checking outputs of '/nix/store/fwp4m6yf63kzkrndzjy1j4yxx6l8x4hm-kzipmix-20200115.drv'...
kzipmix> Running phase: unpackPhase
kzipmix> unpacking source archive /nix/store/793388c8dn8s0ppxgan1ysmnb1ws8961-kzipmix-20200115-linux.tar.gz
kzipmix> source root is kzipmix-20200115-linux
kzipmix> setting SOURCE_DATE_EPOCH to timestamp 1579041769 of file "kzipmix-20200115-linux/readme.txt"
kzipmix> Running phase: patchPhase
kzipmix> Running phase: updateAutotoolsGnuConfigScriptsPhase
kzipmix> Running phase: configurePhase
kzipmix> no configure script, doing nothing
kzipmix> Running phase: buildPhase
kzipmix> no Makefile or custom buildPhase, doing nothing
kzipmix> Running phase: installPhase
kzipmix> Running phase: fixupPhase
kzipmix> shrinking RPATHs of ELF executables and libraries in /nix/store/kvb1s011h19k6ywmamhv1jzaj2mrx9jm-kzipmix-20200115
kzipmix> shrinking /nix/store/kvb1s011h19k6ywmamhv1jzaj2mrx9jm-kzipmix-20200115/bin/kzip
kzipmix> shrinking /nix/store/kvb1s011h19k6ywmamhv1jzaj2mrx9jm-kzipmix-20200115/bin/zipmix
kzipmix> checking for references to /build/ in /nix/store/kvb1s011h19k6ywmamhv1jzaj2mrx9jm-kzipmix-20200115...
kzipmix> patching script interpreter paths in /nix/store/kvb1s011h19k6ywmamhv1jzaj2mrx9jm-kzipmix-20200115
kzipmix> stripping (with command strip and flags -S -p) in  /nix/store/kvb1s011h19k6ywmamhv1jzaj2mrx9jm-kzipmix-20200115/bin

```
