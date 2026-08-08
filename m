From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.production: 595.84 -> 595.91.07
Date: Sat, 08 Aug 2026 15:54:40 +0000
Message-ID: <549207.c5226871885@nixpkgs.nixlore.dev>
In-Reply-To: <549207@nixpkgs.nixlore.dev>
References: <549207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549207#issuecomment-5226871885
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 549207 --extra-nixpkgs-config '{ nvidia.acceptLicense = true; }' --checkout commit`
Commit: `a1459e25d981f415dec3c065b2e7f973d1bb5a77`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- tuxclocker
- tuxclocker-nvidia-plugin
- tuxclocker-plugins-with-unfree
- xpraWithNvenc

  :white_check_mark: 26 packages built:

- bottles
- bottles-unwrapped
- gl-gsync-demo
- goverlay
- gwe
- libvibrant
- linuxPackages.nvidia_x11 (linuxKernel.packages.linux_6_1.nvidia_x11, linuxPackages.nvidia_x11_production, linuxPackages_latest.nvidia_x11, linuxPackages_latest.nvidia_x11_production, linuxPackages_xanmod.nvidia_x11, linuxPackages_xanmod.nvidia_x11_production, linuxPackages_xanmod_latest.nvidia_x11, linuxPackages_xanmod_latest.nvidia_x11_production, linuxPackages_xanmod_stable.nvidia_x11, linuxPackages_xanmod_stable.nvidia_x11_production, linuxPackages_zen.nvidia_x11, linuxPackages_zen.nvidia_x11_production)
- linuxKernel.packages.linux_5_10.nvidia_x11_stable_open (linuxKernel.packages.linux_5_10.nvidia_x11_production_open)
- linuxKernel.packages.linux_5_15.nvidia_x11_stable_open (linuxKernel.packages.linux_5_15.nvidia_x11_production_open)
- linuxKernel.packages.linux_6_1.nvidia_x11_stable_open (linuxKernel.packages.linux_6_1.nvidia_x11_production_open)
- linuxKernel.packages.linux_6_12.nvidia_x11_stable_open (linuxKernel.packages.linux_6_12.nvidia_x11_production_open)
- linuxPackages.nvidia_x11_stable_open (linuxPackages.nvidia_x11_production_open)
- linuxKernel.packages.linux_6_6.nvidia_x11_stable_open (linuxKernel.packages.linux_6_6.nvidia_x11_production_open)
- linuxPackages_latest.nvidia_x11_stable_open (linuxPackages_latest.nvidia_x11_production_open)
- linuxPackages_xanmod.nvidia_x11_stable_open (linuxPackages_xanmod.nvidia_x11_production_open)
- linuxPackages_xanmod_latest.nvidia_x11_stable_open (linuxPackages_xanmod_latest.nvidia_x11_production_open, linuxPackages_xanmod_stable.nvidia_x11_production_open, linuxPackages_xanmod_stable.nvidia_x11_stable_open)
- linuxPackages_zen.nvidia_x11_stable_open (linuxPackages_zen.nvidia_x11_production_open)
- mangohud
- mangojuice
- nero-umu
- nvfancontrol
- pantheon.elementary-greeter
- pantheon.elementary-monitor
- pantheon.wingpanel-with-indicators
- vibrantlinux
- xfce4-sensors-plugin

---

xpraWithNvenc
<pre>
/nix/store/29isvm6vfq10c528i31igdiy3fnvjcm3-glibc-2.42-67-dev/include/bits/stdio2.h(305): error: linkage specification is incompatible with previous &quot;fgets&quot; (declared at line 654 of /nix/store/29isvm6vfq10c528i31igdiy3fnvjcm3-glibc-2.42-67-dev/include/stdio.h)
  fgets (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s, int __n,
  ^

/nix/store/29isvm6vfq10c528i31igdiy3fnvjcm3-glibc-2.42-67-dev/include/bits/stdio2.h(322): error: linkage specification is incompatible with previous &quot;fread&quot; (declared at line 728 of /nix/store/29isvm6vfq10c528i31igdiy3fnvjcm3-glibc-2.42-67-dev/include/stdio.h)
  fread (void * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __ptr,
  ^

/nix/store/29isvm6vfq10c528i31igdiy3fnvjcm3-glibc-2.42-67-dev/include/bits/stdio2.h(342): error: linkage specification is incompatible with previous &quot;fgets_unlocked&quot; (declared at line 677 of /nix/store/29isvm6vfq10c528i31igdiy3fnvjcm3-glibc-2.42-67-dev/include/stdio.h)
  fgets_unlocked (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s,
  ^

/nix/store/29isvm6vfq10c528i31igdiy3fnvjcm3-glibc-2.42-67-dev/include/bits/stdio2.h(362): error: linkage specification is incompatible with previous &quot;fread_unlocked&quot; (declared at line 756 of /nix/store/29isvm6vfq10c528i31igdiy3fnvjcm3-glibc-2.42-67-dev/include/stdio.h)
  fread_unlocked (void * __restrict const __attribute__ ((__pass_object_size__ (0))) __ptr,
  ^

21 errors detected in the compilation of &quot;fs/share/xpra/cuda/BGRX_to_YUV444.cu&quot;.

failed to rebuild the cuda kernels [&#x27;XRGB_to_NV12&#x27;, &#x27;XRGB_to_YUV444&#x27;, &#x27;BGRX_to_NV12&#x27;, &#x27;BGRX_to_YUV444&#x27;, &#x27;BGRX_to_RGB&#x27;, &#x27;RGBX_to_RGB&#x27;, &#x27;RGBA_to_RGBAP&#x27;, &#x27;BGRA_to_RGBAP&#x27;]</pre>
