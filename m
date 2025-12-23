From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-sdl2: fix 404ing src.url
Date: Tue, 23 Dec 2025 02:48:45 +0000
Message-ID: <473018.c3684856683@nixpkgs.nixlore.dev>
In-Reply-To: <473018@nixpkgs.nixlore.dev>
References: <473018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473018#issuecomment-3684856683
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #473018
- Attribute: `guile-sdl2`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).guile-sdl2.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/5r91n6drn3f6gmqdncivlbnfybqxs4cs-guile-sdl2-0.8.0.tar.gz.drv
building '/nix/store/5r91n6drn3f6gmqdncivlbnfybqxs4cs-guile-sdl2-0.8.0.tar.gz.drv'...
guile-sdl2> structuredAttrs is enabled
guile-sdl2> 
guile-sdl2> trying https://files.dthompson.us/releases/guile-sdl2/guile-sdl2-0.8.0.tar.gz
guile-sdl2>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
guile-sdl2>                                  Dload  Upload   Total   Spent    Left  Speed
guile-sdl2> 100 280686 100 280686   0     0 682431     0  --:--:-- --:--:-- --:--:-- 681276

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --rebuild --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).guile-sdl2'`
- **Status**: Exit Code: 0

Package Build Logs (Last 100 lines)
```
...
guile-sdl2> Running phase: installPhase
guile-sdl2> install flags: SHELL=/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash GUILE_AUTO_COMPILE=0 install
guile-sdl2> make[1]: Entering directory '/build/guile-sdl2-0.8.0'
guile-sdl2> make[1]: Nothing to be done for 'install-exec-am'.
guile-sdl2>  /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/mkdir -p '/nix/store/gq3h6y4lkcgvzzd422xza5bg151wmd8g-guile-sdl2-0.8.0/share/info'
guile-sdl2>  /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/install -c -m 644 ./doc/guile-sdl2.info '/nix/store/gq3h6y4lkcgvzzd422xza5bg151wmd8g-guile-sdl2-0.8.0/share/info'
guile-sdl2>  /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/mkdir -p '/nix/store/gq3h6y4lkcgvzzd422xza5bg151wmd8g-guile-sdl2-0.8.0/share/guile/site/3.0'
guile-sdl2>  /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/mkdir -p '/nix/store/gq3h6y4lkcgvzzd422xza5bg151wmd8g-guile-sdl2-0.8.0/share/guile/site/3.0/sdl2/input'
guile-sdl2>  /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/install -c -m 644  sdl2/input/keyboard.scm sdl2/input/joystick.scm sdl2/input/game-controller.scm sdl2/input/mouse.scm sdl2/input/text.scm sdl2/input/sensor.scm '/nix/store/gq3h6y4lkcgvzzd422xza5bg151wmd8g-guile-sdl2-0.8.0/share/guile/site/3.0/sdl2/input'
guile-sdl2>  /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/mkdir -p '/nix/store/gq3h6y4lkcgvzzd422xza5bg151wmd8g-guile-sdl2-0.8.0/share/guile/site/3.0/sdl2/bindings'
guile-sdl2>  /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/install -c -m 644  sdl2/bindings/image.scm sdl2/bindings/ttf.scm sdl2/bindings/mixer.scm '/nix/store/gq3h6y4lkcgvzzd422xza5bg151wmd8g-guile-sdl2-0.8.0/share/guile/site/3.0/sdl2/bindings'
guile-sdl2>  /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/install -c -m 644  sdl2.scm '/nix/store/gq3h6y4lkcgvzzd422xza5bg151wmd8g-guile-sdl2-0.8.0/share/guile/site/3.0/.'
guile-sdl2>  /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/mkdir -p '/nix/store/gq3h6y4lkcgvzzd422xza5bg151wmd8g-guile-sdl2-0.8.0/share/guile/site/3.0/sdl2'
guile-sdl2>  /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/install -c -m 644  sdl2/config.scm sdl2/bindings.scm sdl2/blend-mode.scm sdl2/clipboard.scm sdl2/hints.scm sdl2/rect.scm sdl2/surface.scm sdl2/render.scm sdl2/video.scm sdl2/audio.scm sdl2/events.scm sdl2/image.scm sdl2/ttf.scm sdl2/mixer.scm '/nix/store/gq3h6y4lkcgvzzd422xza5bg151wmd8g-guile-sdl2-0.8.0/share/guile/site/3.0/sdl2'
guile-sdl2>  /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/mkdir -p '/nix/store/gq3h6y4lkcgvzzd422xza5bg151wmd8g-guile-sdl2-0.8.0/lib/guile/3.0/site-ccache'
guile-sdl2>  /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/mkdir -p '/nix/store/gq3h6y4lkcgvzzd422xza5bg151wmd8g-guile-sdl2-0.8.0/lib/guile/3.0/site-ccache/sdl2/input'
guile-sdl2>  /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/install -c -m 644  sdl2/input/keyboard.go sdl2/input/joystick.go sdl2/input/game-controller.go sdl2/input/mouse.go sdl2/input/text.go sdl2/input/sensor.go '/nix/store/gq3h6y4lkcgvzzd422xza5bg151wmd8g-guile-sdl2-0.8.0/lib/guile/3.0/site-ccache/sdl2/input'
guile-sdl2>  /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/mkdir -p '/nix/store/gq3h6y4lkcgvzzd422xza5bg151wmd8g-guile-sdl2-0.8.0/lib/guile/3.0/site-ccache/sdl2/bindings'
guile-sdl2>  /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/install -c -m 644  sdl2/bindings/image.go sdl2/bindings/ttf.go sdl2/bindings/mixer.go '/nix/store/gq3h6y4lkcgvzzd422xza5bg151wmd8g-guile-sdl2-0.8.0/lib/guile/3.0/site-ccache/sdl2/bindings'
guile-sdl2>  /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/install -c -m 644  sdl2.go '/nix/store/gq3h6y4lkcgvzzd422xza5bg151wmd8g-guile-sdl2-0.8.0/lib/guile/3.0/site-ccache/.'
guile-sdl2>  /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/mkdir -p '/nix/store/gq3h6y4lkcgvzzd422xza5bg151wmd8g-guile-sdl2-0.8.0/lib/guile/3.0/site-ccache/sdl2'
guile-sdl2>  /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/install -c -m 644  sdl2/config.go sdl2/bindings.go sdl2/blend-mode.go sdl2/clipboard.go sdl2/hints.go sdl2/rect.go sdl2/surface.go sdl2/render.go sdl2/video.go sdl2/audio.go sdl2/events.go sdl2/image.go sdl2/ttf.go sdl2/mixer.go '/nix/store/gq3h6y4lkcgvzzd422xza5bg151wmd8g-guile-sdl2-0.8.0/lib/guile/3.0/site-ccache/sdl2'
guile-sdl2> make[1]: Leaving directory '/build/guile-sdl2-0.8.0'
guile-sdl2> Running phase: fixupPhase
guile-sdl2> shrinking RPATHs of ELF executables and libraries in /nix/store/gq3h6y4lkcgvzzd422xza5bg151wmd8g-guile-sdl2-0.8.0
guile-sdl2> shrinking /nix/store/gq3h6y4lkcgvzzd422xza5bg151wmd8g-guile-sdl2-0.8.0/lib/guile/3.0/site-ccache/sdl2/input/keyboard.go
guile-sdl2> patchelf: cannot find section '.dynstr'. The input file is most likely statically linked
guile-sdl2> shrinking /nix/store/gq3h6y4lkcgvzzd422xza5bg151wmd8g-guile-sdl2-0.8.0/lib/guile/3.0/site-ccache/sdl2/input/joystick.go
guile-sdl2> patchelf: cannot find section '.dynstr'. The input file is most likely statically linked
guile-sdl2> shrinking /nix/store/gq3h6y4lkcgvzzd422xza5bg151wmd8g-guile-sdl2-0.8.0/lib/guile/3.0/site-ccache/sdl2/input/game-controller.go
guile-sdl2> patchelf: cannot find section '.dynstr'. The input file is most likely statically linked
guile-sdl2> shrinking /nix/store/gq3h6y4lkcgvzzd422xza5bg151wmd8g-guile-sdl2-0.8.0/lib/guile/3.0/site-ccache/sdl2/input/mouse.go
guile-sdl2> patchelf: cannot find section '.dynstr'. The input file is most likely statically linked
guile-sdl2> shrinking /nix/store/gq3h6y4lkcgvzzd422xza5bg151wmd8g-guile-sdl2-0.8.0/lib/guile/3.0/site-ccache/sdl2/input/text.go
guile-sdl2> patchelf: cannot find section '.dynstr'. The input file is most likely statically linked
guile-sdl2> shrinking /nix/store/gq3h6y4lkcgvzzd422xza5bg151wmd8g-guile-sdl2-0.8.0/lib/guile/3.0/site-ccache/sdl2/input/sensor.go
guile-sdl2> patchelf: cannot find section '.dynstr'. The input file is most likely statically linked
guile-sdl2> shrinking /nix/store/gq3h6y4lkcgvzzd422xza5bg151wmd8g-guile-sdl2-0.8.0/lib/guile/3.0/site-ccache/sdl2/bindings/image.go
guile-sdl2> patchelf: cannot find section '.dynstr'. The input file is most likely statically linked
guile-sdl2> shrinking /nix/store/gq3h6y4lkcgvzzd422xza5bg151wmd8g-guile-sdl2-0.8.0/lib/guile/3.0/site-ccache/sdl2/bindings/ttf.go
guile-sdl2> patchelf: cannot find section '.dynstr'. The input file is most likely statically linked
guile-sdl2> shrinking /nix/store/gq3h6y4lkcgvzzd422xza5bg151wmd8g-guile-sdl2-0.8.0/lib/guile/3.0/site-ccache/sdl2/bindings/mixer.go
guile-sdl2> patchelf: cannot find section '.dynstr'. The input file is most likely statically linked
guile-sdl2> shrinking /nix/store/gq3h6y4lkcgvzzd422xza5bg151wmd8g-guile-sdl2-0.8.0/lib/guile/3.0/site-ccache/sdl2/config.go
guile-sdl2> patchelf: cannot find section '.dynstr'. The input file is most likely statically linked
guile-sdl2> shrinking /nix/store/gq3h6y4lkcgvzzd422xza5bg151wmd8g-guile-sdl2-0.8.0/lib/guile/3.0/site-ccache/sdl2/bindings.go
guile-sdl2> patchelf: cannot find section '.dynstr'. The input file is most likely statically linked
guile-sdl2> shrinking /nix/store/gq3h6y4lkcgvzzd422xza5bg151wmd8g-guile-sdl2-0.8.0/lib/guile/3.0/site-ccache/sdl2/blend-mode.go
guile-sdl2> patchelf: cannot find section '.dynstr'. The input file is most likely statically linked
guile-sdl2> shrinking /nix/store/gq3h6y4lkcgvzzd422xza5bg151wmd8g-guile-sdl2-0.8.0/lib/guile/3.0/site-ccache/sdl2/clipboard.go
guile-sdl2> patchelf: cannot find section '.dynstr'. The input file is most likely statically linked
guile-sdl2> shrinking /nix/store/gq3h6y4lkcgvzzd422xza5bg151wmd8g-guile-sdl2-0.8.0/lib/guile/3.0/site-ccache/sdl2/hints.go
guile-sdl2> patchelf: cannot find section '.dynstr'. The input file is most likely statically linked
guile-sdl2> shrinking /nix/store/gq3h6y4lkcgvzzd422xza5bg151wmd8g-guile-sdl2-0.8.0/lib/guile/3.0/site-ccache/sdl2/rect.go
guile-sdl2> patchelf: cannot find section '.dynstr'. The input file is most likely statically linked
guile-sdl2> shrinking /nix/store/gq3h6y4lkcgvzzd422xza5bg151wmd8g-guile-sdl2-0.8.0/lib/guile/3.0/site-ccache/sdl2/surface.go
guile-sdl2> patchelf: cannot find section '.dynstr'. The input file is most likely statically linked
guile-sdl2> shrinking /nix/store/gq3h6y4lkcgvzzd422xza5bg151wmd8g-guile-sdl2-0.8.0/lib/guile/3.0/site-ccache/sdl2/render.go
guile-sdl2> patchelf: cannot find section '.dynstr'. The input file is most likely statically linked
guile-sdl2> shrinking /nix/store/gq3h6y4lkcgvzzd422xza5bg151wmd8g-guile-sdl2-0.8.0/lib/guile/3.0/site-ccache/sdl2/video.go
guile-sdl2> patchelf: cannot find section '.dynstr'. The input file is most likely statically linked
guile-sdl2> shrinking /nix/store/gq3h6y4lkcgvzzd422xza5bg151wmd8g-guile-sdl2-0.8.0/lib/guile/3.0/site-ccache/sdl2/audio.go
guile-sdl2> patchelf: cannot find section '.dynstr'. The input file is most likely statically linked
guile-sdl2> shrinking /nix/store/gq3h6y4lkcgvzzd422xza5bg151wmd8g-guile-sdl2-0.8.0/lib/guile/3.0/site-ccache/sdl2/events.go
guile-sdl2> patchelf: cannot find section '.dynstr'. The input file is most likely statically linked
guile-sdl2> shrinking /nix/store/gq3h6y4lkcgvzzd422xza5bg151wmd8g-guile-sdl2-0.8.0/lib/guile/3.0/site-ccache/sdl2/image.go
guile-sdl2> patchelf: cannot find section '.dynstr'. The input file is most likely statically linked
guile-sdl2> shrinking /nix/store/gq3h6y4lkcgvzzd422xza5bg151wmd8g-guile-sdl2-0.8.0/lib/guile/3.0/site-ccache/sdl2/ttf.go
guile-sdl2> patchelf: cannot find section '.dynstr'. The input file is most likely statically linked
guile-sdl2> shrinking /nix/store/gq3h6y4lkcgvzzd422xza5bg151wmd8g-guile-sdl2-0.8.0/lib/guile/3.0/site-ccache/sdl2/mixer.go
guile-sdl2> patchelf: cannot find section '.dynstr'. The input file is most likely statically linked
guile-sdl2> shrinking /nix/store/gq3h6y4lkcgvzzd422xza5bg151wmd8g-guile-sdl2-0.8.0/lib/guile/3.0/site-ccache/sdl2.go
guile-sdl2> patchelf: cannot find section '.dynstr'. The input file is most likely statically linked
guile-sdl2> checking for references to /build/ in /nix/store/gq3h6y4lkcgvzzd422xza5bg151wmd8g-guile-sdl2-0.8.0...
guile-sdl2> patchelf: cannot find section '.dynstr'. The input file is most likely statically linked
guile-sdl2> patchelf: cannot find section '.dynstr'. The input file is most likely statically linked
guile-sdl2> patchelf: cannot find section '.dynstr'. The input file is most likely statically linked
guile-sdl2> patchelf: cannot find section '.dynstr'. The input file is most likely statically linked
guile-sdl2> patchelf: cannot find section '.dynstr'. The input file is most likely statically linked
guile-sdl2> patchelf: cannot find section '.dynstr'. The input file is most likely statically linked
guile-sdl2> patchelf: cannot find section '.dynstr'. The input file is most likely statically linked
guile-sdl2> patchelf: cannot find section '.dynstr'. The input file is most likely statically linked
guile-sdl2> patchelf: cannot find section '.dynstr'. The input file is most likely statically linked
guile-sdl2> patchelf: cannot find section '.dynstr'. The input file is most likely statically linked
guile-sdl2> patchelf: cannot find section '.dynstr'. The input file is most likely statically linked
guile-sdl2> patchelf: cannot find section '.dynstr'. The input file is most likely statically linked
guile-sdl2> patchelf: cannot find section '.dynstr'. The input file is most likely statically linked
guile-sdl2> patchelf: cannot find section '.dynstr'. The input file is most likely statically linked
guile-sdl2> patchelf: cannot find section '.dynstr'. The input file is most likely statically linked
guile-sdl2> patchelf: cannot find section '.dynstr'. The input file is most likely statically linked
guile-sdl2> patchelf: cannot find section '.dynstr'. The input file is most likely statically linked
guile-sdl2> patchelf: cannot find section '.dynstr'. The input file is most likely statically linked
guile-sdl2> patchelf: cannot find section '.dynstr'. The input file is most likely statically linked
guile-sdl2> patchelf: cannot find section '.dynstr'. The input file is most likely statically linked
guile-sdl2> patchelf: cannot find section '.dynstr'. The input file is most likely statically linked
guile-sdl2> patchelf: cannot find section '.dynstr'. The input file is most likely statically linked
guile-sdl2> patchelf: cannot find section '.dynstr'. The input file is most likely statically linked
guile-sdl2> patchelf: cannot find section '.dynstr'. The input file is most likely statically linked
guile-sdl2> patching script interpreter paths in /nix/store/gq3h6y4lkcgvzzd422xza5bg151wmd8g-guile-sdl2-0.8.0
guile-sdl2> stripping (with command strip and flags -S -p) in  /nix/store/gq3h6y4lkcgvzzd422xza5bg151wmd8g-guile-sdl2-0.8.0/lib
```
