From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inform7: update to live src
Date: Tue, 23 Dec 2025 03:34:40 +0000
Message-ID: <473010.c3684959260@nixpkgs.nixlore.dev>
In-Reply-To: <473010@nixpkgs.nixlore.dev>
References: <473010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473010#issuecomment-3684959260
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #473010
- Attribute: `inform7`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).inform7.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/s75k41imjp0yny77rjwvr15y2lf804f4-source.drv
building '/nix/store/s75k41imjp0yny77rjwvr15y2lf804f4-source.drv'...
source> structuredAttrs is enabled
source> 
source> trying http://emshort.com/inform-app-archive/6M62/I7_6M62_Linux_all.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source> 100 22730k 100 22730k   0     0 24881k     0  --:--:-- --:--:-- --:--:-- 24869k
source> unpacking source archive /build/I7_6M62_Linux_all.tar.gz

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).inform7'`
- **Status**: Exit Code: 0

Package Build Logs
```
this derivation will be built:
  /nix/store/ywnr596mykz22drx316gnw8wjqp0r7hv-inform7-6M62.drv
building '/nix/store/ywnr596mykz22drx316gnw8wjqp0r7hv-inform7-6M62.drv'...
inform7> Running phase: unpackPhase
inform7> unpacking source archive /nix/store/imaxwax3ip6wjbns6zv64hy2hg1l4q1l-source
inform7> source root is source
inform7> Running phase: patchPhase
inform7> Running phase: updateAutotoolsGnuConfigScriptsPhase
inform7> Running phase: configurePhase
inform7> no configure script, doing nothing
inform7> Running phase: buildPhase
inform7> no Makefile or custom buildPhase, doing nothing
inform7> Running phase: installPhase
inform7> /nix/store/imaxwax3ip6wjbns6zv64hy2hg1l4q1l-source /build/source
inform7> /build/source
inform7> substituteStream() in derivation inform7-6M62: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file '/nix/store/2nd9prn1ibxqwxfbad0pjav4c651vvph-inform7-6M62/bin/i7')
inform7> Running phase: fixupPhase
inform7> moving /nix/store/2nd9prn1ibxqwxfbad0pjav4c651vvph-inform7-6M62/man to /nix/store/2nd9prn1ibxqwxfbad0pjav4c651vvph-inform7-6M62/share/man
inform7> shrinking RPATHs of ELF executables and libraries in /nix/store/2nd9prn1ibxqwxfbad0pjav4c651vvph-inform7-6M62
inform7> shrinking /nix/store/2nd9prn1ibxqwxfbad0pjav4c651vvph-inform7-6M62/share/inform7/Compilers/cBlorb
inform7> patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
inform7> shrinking /nix/store/2nd9prn1ibxqwxfbad0pjav4c651vvph-inform7-6M62/share/inform7/Compilers/ni
inform7> patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
inform7> shrinking /nix/store/2nd9prn1ibxqwxfbad0pjav4c651vvph-inform7-6M62/share/inform7/Compilers/intest
inform7> patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
inform7> shrinking /nix/store/2nd9prn1ibxqwxfbad0pjav4c651vvph-inform7-6M62/share/inform7/Compilers/inform6
inform7> patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
inform7> shrinking /nix/store/2nd9prn1ibxqwxfbad0pjav4c651vvph-inform7-6M62/share/inform7/Interpreters/dumb-git
inform7> patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
inform7> shrinking /nix/store/2nd9prn1ibxqwxfbad0pjav4c651vvph-inform7-6M62/share/inform7/Interpreters/dumb-frotz
inform7> patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
inform7> shrinking /nix/store/2nd9prn1ibxqwxfbad0pjav4c651vvph-inform7-6M62/share/inform7/Interpreters/dumb-glulxe
inform7> patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
inform7> checking for references to /build/ in /nix/store/2nd9prn1ibxqwxfbad0pjav4c651vvph-inform7-6M62...
inform7> patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
inform7> patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
inform7> patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
inform7> patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
inform7> patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
inform7> patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
inform7> patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
inform7> gzipping man pages under /nix/store/2nd9prn1ibxqwxfbad0pjav4c651vvph-inform7-6M62/share/man/
inform7> patching script interpreter paths in /nix/store/2nd9prn1ibxqwxfbad0pjav4c651vvph-inform7-6M62
inform7> stripping (with command strip and flags -S -p) in  /nix/store/2nd9prn1ibxqwxfbad0pjav4c651vvph-inform7-6M62/libexec /nix/store/2nd9prn1ibxqwxfbad0pjav4c651vvph-inform7-6M62/bin

```
