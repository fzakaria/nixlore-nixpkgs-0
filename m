From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ifm: 2015-11-08 -> 5.5
Date: Tue, 23 Dec 2025 02:25:24 +0000
Message-ID: <472869.c3684819441@nixpkgs.nixlore.dev>
In-Reply-To: <472869@nixpkgs.nixlore.dev>
References: <472869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472869#issuecomment-3684819441
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #472869
- Attribute: `ifm`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).ifm.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/xnw99x06l4av4233sdwz03q7zswcb7a2-source.drv
building '/nix/store/xnw99x06l4av4233sdwz03q7zswcb7a2-source.drv'...
source> structuredAttrs is enabled
source> 
source> trying https://git.sr.ht/~zondo/ifm/archive/5.5.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source> 100 311981   0 311981   0     0 287659     0  --:--:--  0:00:01 --:--:-- 287805
source> unpacking source archive /build/5.5.tar.gz

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).ifm'`
- **Status**: Exit Code: 0

Package Build Logs (Last 100 lines)
```
...
ifm> make[3]: Leaving directory '/build/source/src/libfig'
ifm> make[2]: Leaving directory '/build/source/src/libfig'
ifm> Making install in libvars
ifm> make[2]: Entering directory '/build/source/src/libvars'
ifm> make[3]: Entering directory '/build/source/src/libvars'
ifm> make[3]: Nothing to be done for 'install-exec-am'.
ifm> make[3]: Nothing to be done for 'install-data-am'.
ifm> make[3]: Leaving directory '/build/source/src/libvars'
ifm> make[2]: Leaving directory '/build/source/src/libvars'
ifm> make[2]: Entering directory '/build/source/src'
ifm> make[3]: Entering directory '/build/source/src'
ifm>  /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/mkdir -p '/nix/store/nz28hswa7d9migsbblqy05g8igklq2s7-ifm-5.5/bin'
ifm>   /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/install -c ifm '/nix/store/nz28hswa7d9migsbblqy05g8igklq2s7-ifm-5.5/bin'
ifm> make[3]: Nothing to be done for 'install-data-am'.
ifm> make[3]: Leaving directory '/build/source/src'
ifm> make[2]: Leaving directory '/build/source/src'
ifm> make[1]: Leaving directory '/build/source/src'
ifm> Making install in lib
ifm> make[1]: Entering directory '/build/source/lib'
ifm> make[2]: Entering directory '/build/source/lib'
ifm> make[2]: Nothing to be done for 'install-exec-am'.
ifm>  /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/mkdir -p '/nix/store/nz28hswa7d9migsbblqy05g8igklq2s7-ifm-5.5/share/ifm'
ifm>  /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/install -c -m 644 ifm-init.ifm ifm-pro.ps ifm-rgb.txt helvetica.ifm noshadow.ifm puzzle.ifm reckless.ifm special.ifm verbose.ifm '/nix/store/nz28hswa7d9migsbblqy05g8igklq2s7-ifm-5.5/share/ifm'
ifm> make[2]: Leaving directory '/build/source/lib'
ifm> make[1]: Leaving directory '/build/source/lib'
ifm> Making install in doc
ifm> make[1]: Entering directory '/build/source/doc'
ifm> Making install in conf
ifm> make[2]: Entering directory '/build/source/doc/conf'
ifm> make[3]: Entering directory '/build/source/doc/conf'
ifm> make[3]: Nothing to be done for 'install-exec-am'.
ifm> make[3]: Nothing to be done for 'install-data-am'.
ifm> make[3]: Leaving directory '/build/source/doc/conf'
ifm> make[2]: Leaving directory '/build/source/doc/conf'
ifm> Making install in examples
ifm> make[2]: Entering directory '/build/source/doc/examples'
ifm> Making all in libfig
ifm> Making all in libvars
ifm> make[3]: Entering directory '/build/source/doc/examples'
ifm> make[3]: Nothing to be done for 'install-exec-am'.
ifm> make[3]: Nothing to be done for 'install-data-am'.
ifm> make[3]: Leaving directory '/build/source/doc/examples'
ifm> make[2]: Leaving directory '/build/source/doc/examples'
ifm> make[2]: Entering directory '/build/source/doc'
ifm> make[3]: Entering directory '/build/source/doc'
ifm> make[3]: Nothing to be done for 'install-exec-am'.
ifm> make  install-data-hook
ifm> make[4]: Entering directory '/build/source/doc'
ifm> chmod u+w /nix/store/nz28hswa7d9migsbblqy05g8igklq2s7-ifm-5.5
ifm> /nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash /build/source/etc/install-sh -d /nix/store/nz28hswa7d9migsbblqy05g8igklq2s7-ifm-5.5/doc
ifm> chmod u+w /nix/store/nz28hswa7d9migsbblqy05g8igklq2s7-ifm-5.5/doc
ifm> /nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash /build/source/etc/install-sh -d /nix/store/nz28hswa7d9migsbblqy05g8igklq2s7-ifm-5.5/doc/ifm
ifm> make[4]: Leaving directory '/build/source/doc'
ifm> make[3]: Leaving directory '/build/source/doc'
ifm> make[2]: Leaving directory '/build/source/doc'
ifm> make[1]: Leaving directory '/build/source/doc'
ifm> Making install in man
ifm> make[1]: Entering directory '/build/source/man'
ifm> make[2]: Entering directory '/build/source/man'
ifm> make[2]: Nothing to be done for 'install-exec-am'.
ifm>  /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/mkdir -p '/nix/store/nz28hswa7d9migsbblqy05g8igklq2s7-ifm-5.5/share/man/man1'
ifm>  /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/install -c -m 644 ifm.1 '/nix/store/nz28hswa7d9migsbblqy05g8igklq2s7-ifm-5.5/share/man/man1'
ifm> make[2]: Leaving directory '/build/source/man'
ifm> make[1]: Leaving directory '/build/source/man'
ifm> Making install in progs
ifm> make[1]: Entering directory '/build/source/progs'
ifm> make[2]: Entering directory '/build/source/progs'
ifm>  /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/mkdir -p '/nix/store/nz28hswa7d9migsbblqy05g8igklq2s7-ifm-5.5/bin'
ifm>  /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/install -c tkifm ifm2dev ifm2tex ifm2web scr2ifm '/nix/store/nz28hswa7d9migsbblqy05g8igklq2s7-ifm-5.5/bin'
ifm> make[2]: Nothing to be done for 'install-data-am'.
ifm> make[2]: Leaving directory '/build/source/progs'
ifm> make[1]: Leaving directory '/build/source/progs'
ifm> Making install in tests
ifm> make[1]: Entering directory '/build/source/tests'
ifm> make[2]: Entering directory '/build/source/tests'
ifm> make[2]: Nothing to be done for 'install-exec-am'.
ifm> make[2]: Nothing to be done for 'install-data-am'.
ifm> make[2]: Leaving directory '/build/source/tests'
ifm> make[1]: Leaving directory '/build/source/tests'
ifm> Making install in win32
ifm> make[1]: Entering directory '/build/source/win32'
ifm> make[2]: Entering directory '/build/source/win32'
ifm> make[2]: Nothing to be done for 'install-exec-am'.
ifm> make[2]: Nothing to be done for 'install-data-am'.
ifm> make[2]: Leaving directory '/build/source/win32'
ifm> make[1]: Leaving directory '/build/source/win32'
ifm> make[1]: Entering directory '/build/source'
ifm> make[2]: Entering directory '/build/source'
ifm> make[2]: Nothing to be done for 'install-exec-am'.
ifm> make[2]: Nothing to be done for 'install-data-am'.
ifm> make[2]: Leaving directory '/build/source'
ifm> make[1]: Leaving directory '/build/source'
ifm> Running phase: fixupPhase
ifm> moving /nix/store/nz28hswa7d9migsbblqy05g8igklq2s7-ifm-5.5/doc to /nix/store/nz28hswa7d9migsbblqy05g8igklq2s7-ifm-5.5/share/doc
ifm> shrinking RPATHs of ELF executables and libraries in /nix/store/nz28hswa7d9migsbblqy05g8igklq2s7-ifm-5.5
ifm> shrinking /nix/store/nz28hswa7d9migsbblqy05g8igklq2s7-ifm-5.5/bin/ifm
ifm> checking for references to /build/ in /nix/store/nz28hswa7d9migsbblqy05g8igklq2s7-ifm-5.5...
ifm> gzipping man pages under /nix/store/nz28hswa7d9migsbblqy05g8igklq2s7-ifm-5.5/share/man/
ifm> patching script interpreter paths in /nix/store/nz28hswa7d9migsbblqy05g8igklq2s7-ifm-5.5
ifm> stripping (with command strip and flags -S -p) in  /nix/store/nz28hswa7d9migsbblqy05g8igklq2s7-ifm-5.5/bin
```
