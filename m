From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_xanmod, linux_xanmod_latest: 2026-08-25
Date: Wed, 26 Aug 2026 06:53:48 +0000
Message-ID: <556530.c5421692873@nixpkgs.nixlore.dev>
In-Reply-To: <556530@nixpkgs.nixlore.dev>
References: <556530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556530#issuecomment-5421692873
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 556530 --package linux_xanmod --package linux_xanmod_latest`
Commit: `97aa611db2a85a168c1bc2a329b222d5ccfab92a`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- linux_xanmod
- linux_xanmod_latest

---

linux_xanmod
<pre>btf_encoder__write_elf: write of 6184 bytes to &#x27;drivers/pinctrl/intel/pinctrl-cannonlake.ko.btf&#x27; failed: 2!
/nix/store/w88q44gqd1qg5wmkk7v0h97rpiqvam0l-gcc-wrapper-15.3.0/bin/objcopy: drivers/pinctrl/intel/stmv5mPm[__patchable_function_entries]: No space left on device
Failed to encode BTF
Failed to encode BTF
btf_encoder__write_elf: failed to add .BTF section to &#x27;drivers/pinctrl/intel/pinctrl-alderlake.ko&#x27;: 2!
btf_encoder__write_elf: failed to add .BTF section to &#x27;drivers/pinctrl/intel/pinctrl-broxton.ko&#x27;: 2!
make[2]: *** [../scripts/Makefile.modfinal:57: drivers/pinctrl/intel/pinctrl-cedarfork.ko] Error 1
make[2]: *** Waiting for unfinished jobs....
Failed to encode BTF
Failed to encode BTF
make[2]: *** [../scripts/Makefile.modfinal:57: drivers/pinctrl/cirrus/pinctrl-cs42l43.ko] Error 1
make[2]: *** Deleting file &#x27;drivers/pinctrl/cirrus/pinctrl-cs42l43.ko&#x27;
make[2]: *** [../scripts/Makefile.modfinal:57: drivers/pinctrl/intel/pinctrl-broxton.ko] Error 1
make[2]: *** Deleting file &#x27;drivers/pinctrl/intel/pinctrl-broxton.ko&#x27;
make[2]: *** [../scripts/Makefile.modfinal:57: drivers/pinctrl/intel/pinctrl-alderlake.ko] Error 1
make[2]: *** Deleting file &#x27;drivers/pinctrl/intel/pinctrl-alderlake.ko&#x27;
make[2]: *** [../scripts/Makefile.modfinal:57: drivers/pinctrl/intel/pinctrl-cannonlake.ko] Error 1
make[2]: *** Deleting file &#x27;drivers/pinctrl/intel/pinctrl-cannonlake.ko&#x27;
make[1]: *** [/build/source/Makefile:1986: modules] Error 2
make: *** [/build/source/Makefile:248: __sub-make] Error 2</pre>

linux_xanmod_latest
<pre>  LD [M]  drivers/gpu/drm/vboxvideo/vboxvideo.ko
/nix/store/w88q44gqd1qg5wmkk7v0h97rpiqvam0l-gcc-wrapper-15.3.0/bin/objcopy: unable to copy file &#x27;drivers/gpu/drm/logicvc/logicvc-drm.ko&#x27;; reason: No space left on device
/nix/store/w88q44gqd1qg5wmkk7v0h97rpiqvam0l-gcc-wrapper-15.3.0/bin/objcopy: drivers/gpu/drm/virtio/stAK7yuT[.debug_rnglists]: No space left on device
/nix/store/w88q44gqd1qg5wmkk7v0h97rpiqvam0l-gcc-wrapper-15.3.0/bin/objcopy: drivers/gpu/drm/radeon/stAMmW35[.debug_aranges]: No space left on device
/nix/store/5pa1282x1sasbwhmnah6bny1g9pc2lj1-binutils-2.46/bin/ld.bfd: final link failed: No space left on device
make[2]: *** [../scripts/Makefile.modfinal:59: drivers/gpu/drm/etnaviv/etnaviv.ko] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [../scripts/Makefile.modfinal:59: drivers/gpu/drm/virtio/virtio-gpu.ko] Error 1
make[2]: *** Deleting file &#x27;drivers/gpu/drm/virtio/virtio-gpu.ko&#x27;
make[2]: *** [../scripts/Makefile.modfinal:59: drivers/gpu/drm/radeon/radeon.ko] Error 1
make[2]: *** Deleting file &#x27;drivers/gpu/drm/radeon/radeon.ko&#x27;
make[2]: *** [../scripts/Makefile.modfinal:59: drivers/gpu/drm/logicvc/logicvc-drm.ko] Error 1
make[2]: *** Deleting file &#x27;drivers/gpu/drm/logicvc/logicvc-drm.ko&#x27;
  BTF [M] drivers/gpu/drm/vboxvideo/vboxvideo.ko
  BTF [M] drivers/gpu/drm/xe/xe.ko
  BTF [M] drivers/gpu/drm/i915/i915.ko
  BTF [M] drivers/gpu/drm/nouveau/nouveau.ko
  BTF [M] drivers/gpu/drm/amd/amdgpu/amdgpu.ko
make[1]: *** [/build/source/Makefile:2109: modules] Error 2
make: *** [/build/source/Makefile:248: __sub-make] Error 2</pre>
