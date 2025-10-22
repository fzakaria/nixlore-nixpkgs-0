From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mumble: 1.5.735 -> 1.5.857
Date: Wed, 22 Oct 2025 11:18:51 +0000
Message-ID: <454445.r3365336791@nixpkgs.nixlore.dev>
In-Reply-To: <454445@nixpkgs.nixlore.dev>
References: <454445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454445#pullrequestreview-3365336791
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 454445`
Commit: `23bc67bf0c9244228f64b45e19f0b69aee743834`

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- ioq3-scion

  :white_check_mark: 6 packages built:

- ioquake3
- mumble
- quake3arena
- quake3arena-hires
- quake3demo
- quake3demo-hires

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- ioq3-scion

  :white_check_mark: 6 packages built:

- ioquake3
- mumble
- quake3arena
- quake3arena-hires
- quake3demo
- quake3demo-hires

---

Error logs: `x86_64-darwin`

ioq3-scion
<pre>      _CL_CheckForResend in cl_main.o
      _SV_Init in sv_init.o
  "_sodium_increment", referenced from:
      _Netchan_SendEncrypted in net_chan.o
  "_sodium_init", referenced from:
      _main in sys_main.o
  "_sodium_memzero", referenced from:
      _CL_ConnectionlessPacket in cl_main.o
ld: symbol(s) not found for architecture x86_64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [Makefile:2447: build/release-darwin-x86_64/ioquake3.x86_64] Fehler 1
ld: warning: dylib (/nix/store/yjxlzincrhac0fvc5dy2j0nbg0lqhqhp-zlib-1.3.1/lib/libz.dylib) was built for newer macOS version (11.3) than being linked (10.9)
ld: warning: dylib (/nix/store/cqy40l9zlxkf9mgxgpyx3zqx60yxrv2i-freetype-2.13.3/lib/libfreetype.dylib) was built for newer macOS version (11.3) than being linked (10.9)
ld: warning: dylib (/nix/store/2zcafwlyip58naffwyld2hm88msr5ril-sdl2-compat-2.32.56/lib/libSDL2.dylib) was built for newer macOS version (11.3) than being linked (10.9)
ld: warning: dylib (/nix/store/3gm14l6sq77hs4h79l5qq091yxm8ndlw-libjpeg-turbo-3.1.2/lib/libjpeg.dylib) was built for newer macOS version (11.3) than being linked (10.9)
rm build/release-darwin-x86_64/renderergl2/glsl/calclevels4x_vp.c build/release-darwin-x86_64/renderergl2/glsl/ssao_vp.c build/release-darwin-x86_64/renderergl2/glsl/generic_fp.c build/release-darwin-x86_64/renderergl2/glsl/shadowfill_fp.c build/release-darwin-x86_64/renderergl2/glsl/generic_vp.c build/release-darwin-x86_64/renderergl2/glsl/tonemap_vp.c build/release-darwin-x86_64/renderergl2/glsl/fogpass_fp.c build/release-darwin-x86_64/renderergl2/glsl/fogpass_vp.c build/release-darwin-x86_64/renderergl2/glsl/lightall_fp.c build/release-darwin-x86_64/renderergl2/glsl/calclevels4x_fp.c build/release-darwin-x86_64/renderergl2/glsl/dlight_fp.c build/release-darwin-x86_64/renderergl2/glsl/shadowmask_fp.c build/release-darwin-x86_64/renderergl2/glsl/depthblur_fp.c build/release-darwin-x86_64/renderergl2/glsl/depthblur_vp.c build/release-darwin-x86_64/renderergl2/glsl/texturecolor_vp.c build/release-darwin-x86_64/renderergl2/glsl/shadowmask_vp.c build/release-darwin-x86_64/renderergl2/glsl/bokeh_vp.c build/release-darwin-x86_64/renderergl2/glsl/down4x_vp.c build/release-darwin-x86_64/renderergl2/glsl/down4x_fp.c build/release-darwin-x86_64/renderergl2/glsl/tonemap_fp.c build/release-darwin-x86_64/renderergl2/glsl/shadowfill_vp.c build/release-darwin-x86_64/renderergl2/glsl/texturecolor_fp.c build/release-darwin-x86_64/renderergl2/glsl/lightall_vp.c build/release-darwin-x86_64/renderergl2/glsl/bokeh_fp.c build/release-darwin-x86_64/renderergl2/glsl/pshadow_vp.c build/release-darwin-x86_64/renderergl2/glsl/ssao_fp.c build/release-darwin-x86_64/renderergl2/glsl/pshadow_fp.c build/release-darwin-x86_64/renderergl2/glsl/dlight_vp.c
make[2]: Verzeichnis „/nix/var/nix/builds/nix-build-ioq3-scion-unstable-2024-12-14.drv-0/b/source“ wird verlassen
make[1]: *** [Makefile:1639: targets] Fehler 2
make[1]: Verzeichnis „/nix/var/nix/builds/nix-build-ioq3-scion-unstable-2024-12-14.drv-0/b/source“ wird verlassen
make: *** [Makefile:1550: release] Fehler 2</pre>

---

Error logs: `aarch64-darwin`

ioq3-scion
<pre>      _Netchan_InitSession in net_chan.o
  "_sodium_base642bin", referenced from:
      _Netchan_InitSession in net_chan.o
  "_sodium_bin2base64", referenced from:
      _CL_CheckForResend in cl_main.o
      _SV_Init in sv_init.o
  "_sodium_increment", referenced from:
      _Netchan_SendEncrypted in net_chan.o
  "_sodium_init", referenced from:
      _main in sys_main.o
  "_sodium_memzero", referenced from:
      _CL_ConnectionlessPacket in cl_main.o
ld: symbol(s) not found for architecture arm64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [Makefile:2447: build/release-darwin-arm64/ioquake3.arm64] Fehler 1
rm build/release-darwin-arm64/renderergl2/glsl/bokeh_fp.c build/release-darwin-arm64/renderergl2/glsl/calclevels4x_fp.c build/release-darwin-arm64/renderergl2/glsl/down4x_fp.c build/release-darwin-arm64/renderergl2/glsl/depthblur_fp.c build/release-darwin-arm64/renderergl2/glsl/dlight_fp.c build/release-darwin-arm64/renderergl2/glsl/dlight_vp.c build/release-darwin-arm64/renderergl2/glsl/down4x_vp.c build/release-darwin-arm64/renderergl2/glsl/bokeh_vp.c build/release-darwin-arm64/renderergl2/glsl/depthblur_vp.c build/release-darwin-arm64/renderergl2/glsl/calclevels4x_vp.c build/release-darwin-arm64/renderergl2/glsl/fogpass_fp.c
make[2]: Verzeichnis „/nix/var/nix/builds/nix-build-ioq3-scion-unstable-2024-12-14.drv-0/b/source“ wird verlassen
make[1]: *** [Makefile:1639: targets] Fehler 2
make[1]: Verzeichnis „/nix/var/nix/builds/nix-build-ioq3-scion-unstable-2024-12-14.drv-0/b/source“ wird verlassen
make: *** [Makefile:1550: release] Fehler 2</pre>

Looks good and works fine in a quick test. `ioq3-scion` likes being it's usual snowflake, but the maintainer has told me in the past that it's just this way because he essentially seems to be the only user of that. :/ Not ideal, but also not changeable as far as I can see.

Reviewed-by: dwt <dwt@users.noreply.github.com>
