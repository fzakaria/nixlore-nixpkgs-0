From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.production: 595.99.02 -> 595.104.02
Date: Tue, 22 Sep 2026 18:47:27 +0000
Message-ID: <565966.c5782068381@nixpkgs.nixlore.dev>
In-Reply-To: <565966@nixpkgs.nixlore.dev>
References: <565966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565966#issuecomment-5782068381
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 565966`
Commit: `0535feaeed12aa0702b29163c3f8db606443f191`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- goverlay
- xpraWithNvenc

  :white_check_mark: 28 packages built:

- bottles
- bottles-unwrapped
- gl-gsync-demo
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
- tuxclocker
- tuxclocker-nvidia-plugin
- tuxclocker-plugins-with-unfree
- vibrantlinux
- xfce4-sensors-plugin

---

goverlay
<pre>Hint: (lazarus) normal output directory of package LazOpenGLContext 0.0.1 is not writable: &quot;/nix/store/w15wlgs2jzcvszp1ynvp8spfsa8iwii5-lazarus-qt6-4.8-0/share/lazarus/components/opengl/lib/x86_64-linux/qt6/&quot;
Hint: (lazarus) Fallback output directory of LazOpenGLContext: /build/tmp.IdR5YvV9BA/.lazarus/lib/LazOpenGLContext/lib/x86_64-linux/qt6
Hint: (lazarus) Missing state file of LazOpenGLContext 0.0.1: /build/tmp.IdR5YvV9BA/.lazarus/lib/LazOpenGLContext/lib/x86_64-linux/qt6/lazopenglcontext.compiled
[FORMS.PP] ExceptionOccurred
  Sender=EThread
  Exception=Failed to create new thread
  Stack trace:
  $0000000000445286
  $00000000004456A1
  $000000000097AF64  WORK,  line 1378 of exttools.pas
  $00000000009790C8  EXECUTE,  line 947 of exttools.pas
  $0000000000513D5A  EXECUTE,  line 946 of ideexterntoolintf.pas
  $000000000058C082  COMPILEREQUIREDPACKAGES,  line 4294 of packagesystem.pas
  $0000000000405DF7  STARTBUILDING,  line 893 of lazbuild.lpr
  $0000000000405675  BUILDPROJECT,  line 1046 of lazbuild.lpr
  $00000000004039DA  BUILDFILE,  line 487 of lazbuild.lpr
  $00000000004092ED  RUN,  line 1525 of lazbuild.lpr
  $000000000040C1ED  main,  line 1934 of lazbuild.lpr
Exception at 0000000000445286: EThread:
Failed to create new thread.</pre>

xpraWithNvenc
<pre>
/nix/store/lbjwxax9n0457lgd83rqwpd1l9lgfl7r-glibc-2.42-84-dev/include/bits/stdio2.h(305): error: linkage specification is incompatible with previous &quot;fgets&quot; (declared at line 654 of /nix/store/lbjwxax9n0457lgd83rqwpd1l9lgfl7r-glibc-2.42-84-dev/include/stdio.h)
  fgets (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s, int __n,
  ^

/nix/store/lbjwxax9n0457lgd83rqwpd1l9lgfl7r-glibc-2.42-84-dev/include/bits/stdio2.h(322): error: linkage specification is incompatible with previous &quot;fread&quot; (declared at line 728 of /nix/store/lbjwxax9n0457lgd83rqwpd1l9lgfl7r-glibc-2.42-84-dev/include/stdio.h)
  fread (void * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __ptr,
  ^

/nix/store/lbjwxax9n0457lgd83rqwpd1l9lgfl7r-glibc-2.42-84-dev/include/bits/stdio2.h(342): error: linkage specification is incompatible with previous &quot;fgets_unlocked&quot; (declared at line 677 of /nix/store/lbjwxax9n0457lgd83rqwpd1l9lgfl7r-glibc-2.42-84-dev/include/stdio.h)
  fgets_unlocked (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s,
  ^

/nix/store/lbjwxax9n0457lgd83rqwpd1l9lgfl7r-glibc-2.42-84-dev/include/bits/stdio2.h(362): error: linkage specification is incompatible with previous &quot;fread_unlocked&quot; (declared at line 756 of /nix/store/lbjwxax9n0457lgd83rqwpd1l9lgfl7r-glibc-2.42-84-dev/include/stdio.h)
  fread_unlocked (void * __restrict const __attribute__ ((__pass_object_size__ (0))) __ptr,
  ^

21 errors detected in the compilation of &quot;fs/share/xpra/cuda/RGBA_to_RGBAP.cu&quot;.

failed to rebuild the cuda kernels [&#x27;XRGB_to_NV12&#x27;, &#x27;XRGB_to_YUV444&#x27;, &#x27;BGRX_to_NV12&#x27;, &#x27;BGRX_to_YUV444&#x27;, &#x27;BGRX_to_RGB&#x27;, &#x27;RGBX_to_RGB&#x27;, &#x27;RGBA_to_RGBAP&#x27;, &#x27;BGRA_to_RGBAP&#x27;]</pre>
