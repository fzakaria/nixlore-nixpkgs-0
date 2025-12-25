From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-cve-search: update hash
Date: Thu, 25 Dec 2025 23:24:28 +0000
Message-ID: <472267.c3691814681@nixpkgs.nixlore.dev>
In-Reply-To: <472267@nixpkgs.nixlore.dev>
References: <472267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472267#issuecomment-3691814681
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #472267
- Attribute: `go-cve-search`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).go-cve-search.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/ipbvvsvn9m70n078mhwrxwks7k4pihvy-source.drv
building '/nix/store/ipbvvsvn9m70n078mhwrxwks7k4pihvy-source.drv'...
source> structuredAttrs is enabled
source> 
source> trying https://github.com/s-index/go-cve-search/archive/refs/tags/v0.1.4.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
source> 100  4972k   0  4972k   0     0  5514k     0  --:--:-- --:--:-- --:--:-- 12366k
source> unpacking source archive /build/download.tar.gz

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).go-cve-search'`
- **Status**: Exit Code: 0

Package Build Logs
```
this derivation will be built:
  /nix/store/81zaidcqh5mg69g2jr7q6kylg2ixxyk1-go-cve-search-0.1.4.drv
building '/nix/store/81zaidcqh5mg69g2jr7q6kylg2ixxyk1-go-cve-search-0.1.4.drv'...
go-cve-search> Running phase: unpackPhase
go-cve-search> unpacking source archive /nix/store/jxz3di39cwjzi4pq974xv2lbnsbd4026-source
go-cve-search> source root is source
go-cve-search> Running phase: patchPhase
go-cve-search> Running phase: updateAutotoolsGnuConfigScriptsPhase
go-cve-search> Running phase: configurePhase
go-cve-search> Running phase: buildPhase
go-cve-search> Building subPackage .
go-cve-search> Building subPackage ./models
go-cve-search> Building subPackage ./nvd
go-cve-search> Running phase: installPhase
go-cve-search> Running phase: fixupPhase
go-cve-search> shrinking RPATHs of ELF executables and libraries in /nix/store/9s19ihwg2isga22khgmbh4lg3jxly87r-go-cve-search-0.1.4
go-cve-search> shrinking /nix/store/9s19ihwg2isga22khgmbh4lg3jxly87r-go-cve-search-0.1.4/bin/go-cve-search
go-cve-search> checking for references to /build/ in /nix/store/9s19ihwg2isga22khgmbh4lg3jxly87r-go-cve-search-0.1.4...
go-cve-search> patching script interpreter paths in /nix/store/9s19ihwg2isga22khgmbh4lg3jxly87r-go-cve-search-0.1.4
go-cve-search> stripping (with command strip and flags -S -p) in  /nix/store/9s19ihwg2isga22khgmbh4lg3jxly87r-go-cve-search-0.1.4/bin

```
