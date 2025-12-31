From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goconvey: fix go 1.25 build error by explicitly using buildGo124Module
Date: Wed, 31 Dec 2025 17:34:43 +0000
Message-ID: <475675.c3702573645@nixpkgs.nixlore.dev>
In-Reply-To: <475675@nixpkgs.nixlore.dev>
References: <475675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475675#issuecomment-3702573645
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #475675
- Attribute: `goconvey`
- System: `x86_64-linux`

### Step 1: Build `.src`

- **Command**: `nix-build --no-out-link --substituters '' --expr 'with import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }; goconvey.src'`
- **Status**: Exit Code: 0

src Build Logs
```
this derivation will be built:
  /nix/store/r3mszcg35gbr1y3lsnpj43x7q069r0fq-source.drv
building '/nix/store/r3mszcg35gbr1y3lsnpj43x7q069r0fq-source.drv'...
structuredAttrs is enabled

trying https://github.com/smartystreets/goconvey/archive/a50310f1e3e53e63e2d23eb904f853aa388a5988.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
100  1447k   0  1447k   0     0  1918k     0  --:--:-- --:--:-- --:--:--  8433k
unpacking source archive /build/download.tar.gz
/nix/store/gj6kavbrapq5zz0kwyad1vk108njl53l-source

```
### Step 2: Build `.goModules`

- **Command**: `nix-build --no-out-link --substituters '' --expr 'with import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }; goconvey.goModules'`
- **Status**: Exit Code: 0

goModules Build Logs (Last 100 lines)
```
...
shrinking /nix/store/136f119dyim8an9n369k7k47bbkp4am1-go-1.24.11/share/go/src/runtime/race/internal/amd64v1/race_freebsd.syso
patchelf: wrong ELF type
shrinking /nix/store/136f119dyim8an9n369k7k47bbkp4am1-go-1.24.11/share/go/src/runtime/race/internal/amd64v1/race_linux.syso
patchelf: wrong ELF type
shrinking /nix/store/136f119dyim8an9n369k7k47bbkp4am1-go-1.24.11/share/go/src/runtime/race/internal/amd64v1/race_netbsd.syso
patchelf: wrong ELF type
shrinking /nix/store/136f119dyim8an9n369k7k47bbkp4am1-go-1.24.11/share/go/src/runtime/race/internal/amd64v1/race_openbsd.syso
patchelf: wrong ELF type
shrinking /nix/store/136f119dyim8an9n369k7k47bbkp4am1-go-1.24.11/share/go/src/runtime/race/internal/amd64v3/race_linux.syso
patchelf: wrong ELF type
shrinking /nix/store/136f119dyim8an9n369k7k47bbkp4am1-go-1.24.11/share/go/src/runtime/race/race_linux_arm64.syso
patchelf: wrong ELF type
shrinking /nix/store/136f119dyim8an9n369k7k47bbkp4am1-go-1.24.11/share/go/src/runtime/race/race_linux_ppc64le.syso
patchelf: wrong ELF type
shrinking /nix/store/136f119dyim8an9n369k7k47bbkp4am1-go-1.24.11/share/go/src/runtime/race/race_linux_s390x.syso
patchelf: wrong ELF type
checking for references to /build/ in /nix/store/136f119dyim8an9n369k7k47bbkp4am1-go-1.24.11...
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: wrong ELF type
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patching script interpreter paths in /nix/store/136f119dyim8an9n369k7k47bbkp4am1-go-1.24.11
stripping (with command strip and flags -S -p) in  /nix/store/136f119dyim8an9n369k7k47bbkp4am1-go-1.24.11/bin
making symlink relative: /nix/store/136f119dyim8an9n369k7k47bbkp4am1-go-1.24.11/bin/gofmt
making symlink relative: /nix/store/136f119dyim8an9n369k7k47bbkp4am1-go-1.24.11/bin/go
building '/nix/store/znx71d9nrmbs3kg444jcblqv13mq7pvs-goconvey-1.8.1-unstable-2024-03-06-go-modules.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/gj6kavbrapq5zz0kwyad1vk108njl53l-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
go: downloading golang.org/x/tools v0.18.0
go: downloading github.com/jtolds/gls v4.20.0+incompatible
go: downloading github.com/smarty/assertions v1.15.1
go: downloading github.com/gopherjs/gopherjs v1.17.2
go: downloading golang.org/x/mod v0.15.0
Running phase: installPhase
/nix/store/2lm0wc7nfzhn1qs27knciszk3j9nj4y8-goconvey-1.8.1-unstable-2024-03-06-go-modules
```
### Step 3: Build Package

- **Command**: `nix build --print-build-logs --no-link --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).goconvey'`
- **Status**: Exit Code: 0

Package Build Logs
```
this derivation will be built:
  /nix/store/cb1si4ff1i47ixqj1h6wlp5gin42w4vw-goconvey-1.8.1-unstable-2024-03-06.drv
building '/nix/store/cb1si4ff1i47ixqj1h6wlp5gin42w4vw-goconvey-1.8.1-unstable-2024-03-06.drv'...
goconvey> Running phase: unpackPhase
goconvey> unpacking source archive /nix/store/gj6kavbrapq5zz0kwyad1vk108njl53l-source
goconvey> source root is source
goconvey> Running phase: patchPhase
goconvey> Running phase: updateAutotoolsGnuConfigScriptsPhase
goconvey> Running phase: configurePhase
goconvey> Running phase: buildPhase
goconvey> Building subPackage .
goconvey> Building subPackage ./convey
goconvey> Building subPackage ./convey/gotest
goconvey> Building subPackage ./convey/reporting
goconvey> Building subPackage ./web/server/api
goconvey> Building subPackage ./web/server/contract
goconvey> Building subPackage ./web/server/executor
goconvey> Building subPackage ./web/server/messaging
goconvey> Building subPackage ./web/server/parser
goconvey> Building subPackage ./web/server/system
goconvey> Building subPackage ./web/server/watch
goconvey> Running phase: checkPhase
goconvey> ok    github.com/smartystreets/goconvey/convey        0.026s
goconvey> ok    github.com/smartystreets/goconvey/convey/gotest 0.004s [no tests to run]
goconvey> ok    github.com/smartystreets/goconvey/convey/reporting      0.004s
goconvey> ok    github.com/smartystreets/goconvey/web/server/api        0.212s
goconvey> ok    github.com/smartystreets/goconvey/web/server/contract   0.006s [no tests to run]
goconvey> ok    github.com/smartystreets/goconvey/web/server/executor   0.007s
goconvey> ok    github.com/smartystreets/goconvey/web/server/messaging  0.003s [no tests to run]
goconvey> ok    github.com/smartystreets/goconvey/web/server/parser     0.006s
goconvey> ok    github.com/smartystreets/goconvey/web/server/system     0.004s
goconvey> ok    github.com/smartystreets/goconvey/web/server/watch      0.010s
goconvey> Running phase: installPhase
goconvey> Running phase: fixupPhase
goconvey> shrinking RPATHs of ELF executables and libraries in /nix/store/1sywyh9xs0ghz1sg07xch5h5kmpms0wv-goconvey-1.8.1-unstable-2024-03-06
goconvey> shrinking /nix/store/1sywyh9xs0ghz1sg07xch5h5kmpms0wv-goconvey-1.8.1-unstable-2024-03-06/bin/goconvey
goconvey> checking for references to /build/ in /nix/store/1sywyh9xs0ghz1sg07xch5h5kmpms0wv-goconvey-1.8.1-unstable-2024-03-06...
goconvey> patching script interpreter paths in /nix/store/1sywyh9xs0ghz1sg07xch5h5kmpms0wv-goconvey-1.8.1-unstable-2024-03-06
goconvey> stripping (with command strip and flags -S -p) in  /nix/store/1sywyh9xs0ghz1sg07xch5h5kmpms0wv-goconvey-1.8.1-unstable-2024-03-06/bin

```
