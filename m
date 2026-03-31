From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mumble: 1.5.939 -> 1.6.0-alpha2
Date: Tue, 31 Mar 2026 08:50:48 +0000
Message-ID: <495932.c4160971126@nixpkgs.nixlore.dev>
In-Reply-To: <495932@nixpkgs.nixlore.dev>
References: <495932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495932#issuecomment-4160971126
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 495932`
Commit: `f7091407fa394e8b9a408cf8eb3096eb2f4a49f4`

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
<pre>      _Netchan_InitSession in net_chan.o
  &quot;_sodium_base642bin&quot;, referenced from:
      _Netchan_InitSession in net_chan.o
  &quot;_sodium_bin2base64&quot;, referenced from:
      _CL_CheckForResend in cl_main.o
      _SV_Init in sv_init.o
  &quot;_sodium_increment&quot;, referenced from:
      _Netchan_SendEncrypted in net_chan.o
  &quot;_sodium_init&quot;, referenced from:
      _main in sys_main.o
  &quot;_sodium_memzero&quot;, referenced from:
      _CL_ConnectionlessPacket in cl_main.o
ld: symbol(s) not found for architecture x86_64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [Makefile:2447: build/release-darwin-x86_64/ioquake3.x86_64] Error 1
rm build/release-darwin-x86_64/renderergl2/glsl/calclevels4x_vp.c build/release-darwin-x86_64/renderergl2/glsl/ssao_vp.c build/release-darwin-x86_64/renderergl2/glsl/generic_fp.c build/release-darwin-x86_64/renderergl2/glsl/shadowfill_fp.c build/release-darwin-x86_64/renderergl2/glsl/generic_vp.c build/release-darwin-x86_64/renderergl2/glsl/tonemap_vp.c build/release-darwin-x86_64/renderergl2/glsl/fogpass_fp.c build/release-darwin-x86_64/renderergl2/glsl/fogpass_vp.c build/release-darwin-x86_64/renderergl2/glsl/lightall_fp.c build/release-darwin-x86_64/renderergl2/glsl/calclevels4x_fp.c build/release-darwin-x86_64/renderergl2/glsl/dlight_fp.c build/release-darwin-x86_64/renderergl2/glsl/shadowmask_fp.c build/release-darwin-x86_64/renderergl2/glsl/depthblur_fp.c build/release-darwin-x86_64/renderergl2/glsl/depthblur_vp.c build/release-darwin-x86_64/renderergl2/glsl/texturecolor_vp.c build/release-darwin-x86_64/renderergl2/glsl/shadowmask_vp.c build/release-darwin-x86_64/renderergl2/glsl/bokeh_vp.c build/release-darwin-x86_64/renderergl2/glsl/down4x_vp.c build/release-darwin-x86_64/renderergl2/glsl/down4x_fp.c build/release-darwin-x86_64/renderergl2/glsl/tonemap_fp.c build/release-darwin-x86_64/renderergl2/glsl/shadowfill_vp.c build/release-darwin-x86_64/renderergl2/glsl/texturecolor_fp.c build/release-darwin-x86_64/renderergl2/glsl/lightall_vp.c build/release-darwin-x86_64/renderergl2/glsl/bokeh_fp.c build/release-darwin-x86_64/renderergl2/glsl/pshadow_vp.c build/release-darwin-x86_64/renderergl2/glsl/ssao_fp.c build/release-darwin-x86_64/renderergl2/glsl/pshadow_fp.c build/release-darwin-x86_64/renderergl2/glsl/dlight_vp.c
make[2]: Leaving directory &#x27;/nix/var/nix/b/09rgrasj0la4dw57giam9a5950/source&#x27;
make[1]: *** [Makefile:1639: targets] Error 2
make[1]: Leaving directory &#x27;/nix/var/nix/b/09rgrasj0la4dw57giam9a5950/source&#x27;
make: *** [Makefile:1550: release] Error 2</pre>

---

Error logs: `aarch64-darwin`

ioq3-scion
<pre>      _Netchan_InitSession in net_chan.o
  &quot;_sodium_base642bin&quot;, referenced from:
      _Netchan_InitSession in net_chan.o
  &quot;_sodium_bin2base64&quot;, referenced from:
      _CL_CheckForResend in cl_main.o
      _SV_Init in sv_init.o
  &quot;_sodium_increment&quot;, referenced from:
      _Netchan_SendEncrypted in net_chan.o
  &quot;_sodium_init&quot;, referenced from:
      _main in sys_main.o
  &quot;_sodium_memzero&quot;, referenced from:
      _CL_ConnectionlessPacket in cl_main.o
ld: symbol(s) not found for architecture arm64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [Makefile:2447: build/release-darwin-arm64/ioquake3.arm64] Error 1
rm build/release-darwin-arm64/renderergl2/glsl/bokeh_fp.c build/release-darwin-arm64/renderergl2/glsl/calclevels4x_fp.c build/release-darwin-arm64/renderergl2/glsl/down4x_fp.c build/release-darwin-arm64/renderergl2/glsl/depthblur_fp.c build/release-darwin-arm64/renderergl2/glsl/dlight_fp.c build/release-darwin-arm64/renderergl2/glsl/dlight_vp.c build/release-darwin-arm64/renderergl2/glsl/down4x_vp.c build/release-darwin-arm64/renderergl2/glsl/bokeh_vp.c build/release-darwin-arm64/renderergl2/glsl/depthblur_vp.c build/release-darwin-arm64/renderergl2/glsl/calclevels4x_vp.c
make[2]: Leaving directory &#x27;/nix/var/nix/b/2hv9lzizc0ivzf1r4cl7807048/source&#x27;
make[1]: *** [Makefile:1639: targets] Error 2
make[1]: Leaving directory &#x27;/nix/var/nix/b/2hv9lzizc0ivzf1r4cl7807048/source&#x27;
make: *** [Makefile:1550: release] Error 2</pre>
