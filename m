From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rita: rename to rita-legacy, update src attribute
Date: Tue, 23 Dec 2025 02:35:30 +0000
Message-ID: <472209.c3684834160@nixpkgs.nixlore.dev>
In-Reply-To: <472209@nixpkgs.nixlore.dev>
References: <472209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472209#issuecomment-3684834160
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #472209
- Attribute: `rita-legacy`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).rita-legacy.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/h9cqp0c3hb30fk8hs2nmcl4vgmas6z3f-source.drv
building '/nix/store/h9cqp0c3hb30fk8hs2nmcl4vgmas6z3f-source.drv'...
source> structuredAttrs is enabled
source> 
source> trying https://github.com/activecm/rita-legacy/archive/refs/tags/v4.8.1.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
source> 100 235689   0 235689   0     0 475692     0  --:--:-- --:--:-- --:--:-- 475692
source> unpacking source archive /build/download.tar.gz

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --rebuild --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).rita-legacy'`
- **Status**: Exit Code: 0

Package Build Logs
```
checking outputs of '/nix/store/f6wkrf3pd8i2dk13ccqvfb90gm0f34lg-rita-legacy-4.8.1.drv'...
rita-legacy> Running phase: unpackPhase
rita-legacy> unpacking source archive /nix/store/6si0nnj1xzq462vpli6mcm6f68npqa9w-source
rita-legacy> source root is source
rita-legacy> Running phase: patchPhase
rita-legacy> Running phase: updateAutotoolsGnuConfigScriptsPhase
rita-legacy> Running phase: configurePhase
rita-legacy> Running phase: buildPhase
rita-legacy> Building subPackage .
rita-legacy> Building subPackage ./commands
rita-legacy> Building subPackage ./config
rita-legacy> Building subPackage ./database
rita-legacy> Building subPackage ./parser
rita-legacy> Building subPackage ./parser/files
rita-legacy> Building subPackage ./parser/parsetypes
rita-legacy> Building subPackage ./pkg/beacon
rita-legacy> Building subPackage ./pkg/beaconproxy
rita-legacy> Building subPackage ./pkg/beaconsni
rita-legacy> Building subPackage ./pkg/blacklist
rita-legacy> Building subPackage ./pkg/certificate
rita-legacy> Building subPackage ./pkg/data
rita-legacy> Building subPackage ./pkg/explodeddns
rita-legacy> Building subPackage ./pkg/host
rita-legacy> Building subPackage ./pkg/hostname
rita-legacy> Building subPackage ./pkg/remover
rita-legacy> Building subPackage ./pkg/sniconn
rita-legacy> Building subPackage ./pkg/uconn
rita-legacy> Building subPackage ./pkg/uconnproxy
rita-legacy> Building subPackage ./pkg/useragent
rita-legacy> Building subPackage ./reporting
rita-legacy> Building subPackage ./reporting/templates
rita-legacy> Building subPackage ./resources
rita-legacy> Building subPackage ./util
rita-legacy> Running phase: checkPhase
rita-legacy> ok         github.com/activecm/rita/commands       0.006s
rita-legacy> ok         github.com/activecm/rita/config 0.004s
rita-legacy> ok         github.com/activecm/rita/parser 0.005s
rita-legacy> ok         github.com/activecm/rita/parser/parsetypes      0.004s
rita-legacy> ?          github.com/activecm/rita/pkg/beacon     [no test files]
rita-legacy> ?          github.com/activecm/rita/pkg/certificate        [no test files]
rita-legacy> ok         github.com/activecm/rita/pkg/data       0.004s
rita-legacy> ?          github.com/activecm/rita/pkg/explodeddns        [no test files]
rita-legacy> ?          github.com/activecm/rita/pkg/host       [no test files]
rita-legacy> ?          github.com/activecm/rita/pkg/hostname   [no test files]
rita-legacy> ?          github.com/activecm/rita/pkg/uconn      [no test files]
rita-legacy> ?          github.com/activecm/rita/pkg/uconnproxy [no test files]
rita-legacy> ?          github.com/activecm/rita/pkg/useragent  [no test files]
rita-legacy> ok         github.com/activecm/rita/util   0.003s
rita-legacy> Running phase: installPhase
rita-legacy> Running phase: fixupPhase
rita-legacy> shrinking RPATHs of ELF executables and libraries in /nix/store/gwigsvpsymryga104wc6jqr43g4vflww-rita-legacy-4.8.1
rita-legacy> shrinking /nix/store/gwigsvpsymryga104wc6jqr43g4vflww-rita-legacy-4.8.1/bin/rita
rita-legacy> checking for references to /build/ in /nix/store/gwigsvpsymryga104wc6jqr43g4vflww-rita-legacy-4.8.1...
rita-legacy> patching script interpreter paths in /nix/store/gwigsvpsymryga104wc6jqr43g4vflww-rita-legacy-4.8.1
rita-legacy> stripping (with command strip and flags -S -p) in  /nix/store/gwigsvpsymryga104wc6jqr43g4vflww-rita-legacy-4.8.1/bin

```
