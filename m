From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lirc: split outputs, and patch several FHS issues
Date: Thu, 12 Mar 2026 20:18:38 +0000
Message-ID: <493000.c4049743935@nixpkgs.nixlore.dev>
In-Reply-To: <493000@nixpkgs.nixlore.dev>
References: <493000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493000#issuecomment-4049743935
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 493000`
Commit: [`7eb24fdfdd98c5409d76f12f2dfe45002e11d287`](https://github.com/NixOS/nixpkgs/commit/7eb24fdfdd98c5409d76f12f2dfe45002e11d287) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7eb24fdfdd98c5409d76f12f2dfe45002e11d287..pull/493000/head))
Merge: [`30296e93b97ff1803615c6b9ace4dfaf6aa81be5`](https://github.com/NixOS/nixpkgs/commit/30296e93b97ff1803615c6b9ace4dfaf6aa81be5)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/23017543810

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- animeko
- dvdstyler
- xine-ui
- xine-ui.dev
- xine-ui.lib
- xine-ui.man
- xpraWithNvenc
- xpraWithNvenc.dist

  :white_check_mark: 64 packages built:

- audacious
- audacious-plugins
- fbida
- fgallery
- geeqie
- kodi (kodiPackages.kodi)
- kodi-gbm
- kodi-wayland
- kodiPackages.a4ksubtitles
- kodiPackages.archive_tool
- kodiPackages.iagl
- kodiPackages.inputstream-adaptive
- kodiPackages.inputstream-ffmpegdirect
- kodiPackages.inputstream-rtmp
- kodiPackages.invidious
- kodiPackages.joystick
- kodiPackages.kodi-platform
- kodiPackages.libretro
- kodiPackages.libretro-2048
- kodiPackages.libretro-fuse
- kodiPackages.libretro-genplus
- kodiPackages.libretro-gw
- kodiPackages.libretro-mgba
- kodiPackages.libretro-nestopia
- kodiPackages.libretro-snes9x
- kodiPackages.netflix
- kodiPackages.orftvthek
- kodiPackages.pvr-hdhomerun
- kodiPackages.pvr-hts
- kodiPackages.pvr-iptvsimple
- kodiPackages.pvr-vdr-vnsi
- kodiPackages.screensaver-asteroids
- kodiPackages.steam-controller
- kodiPackages.vfs-libarchive
- kodiPackages.vfs-rar
- kodiPackages.vfs-sftp
- kodiPackages.visualization-fishbmc
- kodiPackages.visualization-goom
- kodiPackages.visualization-matrix
- kodiPackages.visualization-pictureit
- kodiPackages.visualization-projectm
- kodiPackages.visualization-shadertoy
- kodiPackages.visualization-spectrum
- kodiPackages.visualization-starburst
- kodiPackages.visualization-waveform
- kodiPackages.youtube
- lirc (python313Packages.lirc)
- lirc.dev (python313Packages.lirc.dev)
- lirc.doc (python313Packages.lirc.doc)
- lirc.lib (python313Packages.lirc.lib)
- lirc.man (python313Packages.lirc.man)
- paprefs
- pulseaudioFull
- pulseaudioFull.dev
- python314Packages.lirc
- python314Packages.lirc.dev
- python314Packages.lirc.doc
- python314Packages.lirc.lib
- python314Packages.lirc.man
- rhythmbox
- rosegarden
- x11docker
- xpra
- xpra.dist

---

Error logs: `x86_64-linux`

animeko
<pre>* What went wrong:
A problem occurred configuring project &#x27;:client&#x27;.
&gt; Could not isolate value org.jetbrains.kotlin.gradle.plugin.diagnostics.checkers.MissingNativeStdlibChecker$StdlibExistenceCheckerValueSource$Params_Decorated@6e3456f9 of type MissingNativeStdlibChecker.StdlibExistenceCheckerValueSource.Params
   &gt; Cannot convert relative path &quot;/build&quot;/.konan/kotlin-native-prebuilt-linux-x86_64-2.2.20/klib/common/stdlib to an absolute file.

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.

Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0.

You can use &#x27;--warning-mode all&#x27; to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/8.14.4/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 4m 44s
9 actionable tasks: 9 executed
Configuration cache entry stored.</pre>

xine-ui
<pre>  CC       keys.o
  CC       options.o
In file included from /nix/store/j8irrc0mpx029dw0rmadsjylg7h31ync-glibc-2.42-51-dev/include/bits/getopt_posix.h:27,
                 from /nix/store/j8irrc0mpx029dw0rmadsjylg7h31ync-glibc-2.42-51-dev/include/unistd.h:903,
                 from main.h:28,
                 from options.c:34:
/nix/store/j8irrc0mpx029dw0rmadsjylg7h31ync-glibc-2.42-51-dev/include/bits/getopt_core.h:91:12: error: conflicting types for &#x27;getopt&#x27;; have &#x27;int(int,  char * const*, const char *)&#x27;
   91 | extern int getopt (int ___argc, char *const *___argv, const char *__shortopts)
      |            ^~~~~~
In file included from options.c:29:
../../src/common/getopt.h:136:12: note: previous declaration of &#x27;getopt&#x27; with type &#x27;int(void)&#x27;
  136 | extern int getopt ();
      |            ^~~~~~
make[3]: *** [Makefile:502: options.o] Error 1
make[3]: Leaving directory &#x27;/build/hg-archive/src/fb&#x27;
make[2]: *** [Makefile:431: all-recursive] Error 1
make[2]: Leaving directory &#x27;/build/hg-archive/src&#x27;
make[1]: *** [Makefile:502: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/hg-archive&#x27;
make: *** [Makefile:443: all] Error 2</pre>

xpraWithNvenc
<pre>
/nix/store/j8irrc0mpx029dw0rmadsjylg7h31ync-glibc-2.42-51-dev/include/bits/stdio2.h(305): error: linkage specification is incompatible with previous &quot;fgets&quot; (declared at line 654 of /nix/store/j8irrc0mpx029dw0rmadsjylg7h31ync-glibc-2.42-51-dev/include/stdio.h)
  fgets (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s, int __n,
  ^

/nix/store/j8irrc0mpx029dw0rmadsjylg7h31ync-glibc-2.42-51-dev/include/bits/stdio2.h(322): error: linkage specification is incompatible with previous &quot;fread&quot; (declared at line 728 of /nix/store/j8irrc0mpx029dw0rmadsjylg7h31ync-glibc-2.42-51-dev/include/stdio.h)
  fread (void * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __ptr,
  ^

/nix/store/j8irrc0mpx029dw0rmadsjylg7h31ync-glibc-2.42-51-dev/include/bits/stdio2.h(342): error: linkage specification is incompatible with previous &quot;fgets_unlocked&quot; (declared at line 677 of /nix/store/j8irrc0mpx029dw0rmadsjylg7h31ync-glibc-2.42-51-dev/include/stdio.h)
  fgets_unlocked (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s,
  ^

/nix/store/j8irrc0mpx029dw0rmadsjylg7h31ync-glibc-2.42-51-dev/include/bits/stdio2.h(362): error: linkage specification is incompatible with previous &quot;fread_unlocked&quot; (declared at line 756 of /nix/store/j8irrc0mpx029dw0rmadsjylg7h31ync-glibc-2.42-51-dev/include/stdio.h)
  fread_unlocked (void * __restrict const __attribute__ ((__pass_object_size__ (0))) __ptr,
  ^

21 errors detected in the compilation of &quot;fs/share/xpra/cuda/XRGB_to_YUV444.cu&quot;.

failed to rebuild the cuda kernels [&#x27;XRGB_to_NV12&#x27;, &#x27;XRGB_to_YUV444&#x27;, &#x27;BGRX_to_NV12&#x27;, &#x27;BGRX_to_YUV444&#x27;, &#x27;BGRX_to_RGB&#x27;, &#x27;RGBX_to_RGB&#x27;, &#x27;RGBA_to_RGBAP&#x27;, &#x27;BGRA_to_RGBAP&#x27;]</pre>

---
### `aarch64-linux`

  :x: 7 packages failed to build:

- dvdstyler
- xine-ui
- xine-ui.dev
- xine-ui.lib
- xine-ui.man
- xpraWithNvenc
- xpraWithNvenc.dist

  :white_check_mark: 64 packages built:

- audacious
- audacious-plugins
- fbida
- fgallery
- geeqie
- kodi (kodiPackages.kodi)
- kodi-gbm
- kodi-wayland
- kodiPackages.a4ksubtitles
- kodiPackages.archive_tool
- kodiPackages.iagl
- kodiPackages.inputstream-adaptive
- kodiPackages.inputstream-ffmpegdirect
- kodiPackages.inputstream-rtmp
- kodiPackages.invidious
- kodiPackages.joystick
- kodiPackages.kodi-platform
- kodiPackages.libretro
- kodiPackages.libretro-2048
- kodiPackages.libretro-fuse
- kodiPackages.libretro-genplus
- kodiPackages.libretro-gw
- kodiPackages.libretro-mgba
- kodiPackages.libretro-nestopia
- kodiPackages.libretro-snes9x
- kodiPackages.netflix
- kodiPackages.orftvthek
- kodiPackages.pvr-hdhomerun
- kodiPackages.pvr-hts
- kodiPackages.pvr-iptvsimple
- kodiPackages.pvr-vdr-vnsi
- kodiPackages.screensaver-asteroids
- kodiPackages.steam-controller
- kodiPackages.vfs-libarchive
- kodiPackages.vfs-rar
- kodiPackages.vfs-sftp
- kodiPackages.visualization-fishbmc
- kodiPackages.visualization-goom
- kodiPackages.visualization-matrix
- kodiPackages.visualization-pictureit
- kodiPackages.visualization-projectm
- kodiPackages.visualization-shadertoy
- kodiPackages.visualization-spectrum
- kodiPackages.visualization-starburst
- kodiPackages.visualization-waveform
- kodiPackages.youtube
- lirc (python313Packages.lirc)
- lirc.dev (python313Packages.lirc.dev)
- lirc.doc (python313Packages.lirc.doc)
- lirc.lib (python313Packages.lirc.lib)
- lirc.man (python313Packages.lirc.man)
- paprefs
- pulseaudioFull
- pulseaudioFull.dev
- python314Packages.lirc
- python314Packages.lirc.dev
- python314Packages.lirc.doc
- python314Packages.lirc.lib
- python314Packages.lirc.man
- rhythmbox
- rosegarden
- x11docker
- xpra
- xpra.dist

---

Error logs: `aarch64-linux`

xine-ui
<pre>  CC       keys.o
  CC       options.o
In file included from /nix/store/3s5wwsbvb03zznqqwx6ksmjwkmy7rjq0-glibc-2.42-51-dev/include/bits/getopt_posix.h:27,
                 from /nix/store/3s5wwsbvb03zznqqwx6ksmjwkmy7rjq0-glibc-2.42-51-dev/include/unistd.h:903,
                 from main.h:28,
                 from options.c:34:
/nix/store/3s5wwsbvb03zznqqwx6ksmjwkmy7rjq0-glibc-2.42-51-dev/include/bits/getopt_core.h:91:12: error: conflicting types for &#x27;getopt&#x27;; have &#x27;int(int,  char * const*, const char *)&#x27;
   91 | extern int getopt (int ___argc, char *const *___argv, const char *__shortopts)
      |            ^~~~~~
In file included from options.c:29:
../../src/common/getopt.h:136:12: note: previous declaration of &#x27;getopt&#x27; with type &#x27;int(void)&#x27;
  136 | extern int getopt ();
      |            ^~~~~~
make[3]: *** [Makefile:502: options.o] Error 1
make[3]: Leaving directory &#x27;/build/hg-archive/src/fb&#x27;
make[2]: *** [Makefile:431: all-recursive] Error 1
make[2]: Leaving directory &#x27;/build/hg-archive/src&#x27;
make[1]: *** [Makefile:502: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/hg-archive&#x27;
make: *** [Makefile:443: all] Error 2</pre>

xpraWithNvenc
<pre>
/nix/store/3s5wwsbvb03zznqqwx6ksmjwkmy7rjq0-glibc-2.42-51-dev/include/bits/stdio2.h(305): error: linkage specification is incompatible with previous &quot;fgets&quot; (declared at line 654 of /nix/store/3s5wwsbvb03zznqqwx6ksmjwkmy7rjq0-glibc-2.42-51-dev/include/stdio.h)
  fgets (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s, int __n,
  ^

/nix/store/3s5wwsbvb03zznqqwx6ksmjwkmy7rjq0-glibc-2.42-51-dev/include/bits/stdio2.h(322): error: linkage specification is incompatible with previous &quot;fread&quot; (declared at line 728 of /nix/store/3s5wwsbvb03zznqqwx6ksmjwkmy7rjq0-glibc-2.42-51-dev/include/stdio.h)
  fread (void * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __ptr,
  ^

/nix/store/3s5wwsbvb03zznqqwx6ksmjwkmy7rjq0-glibc-2.42-51-dev/include/bits/stdio2.h(342): error: linkage specification is incompatible with previous &quot;fgets_unlocked&quot; (declared at line 677 of /nix/store/3s5wwsbvb03zznqqwx6ksmjwkmy7rjq0-glibc-2.42-51-dev/include/stdio.h)
  fgets_unlocked (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s,
  ^

/nix/store/3s5wwsbvb03zznqqwx6ksmjwkmy7rjq0-glibc-2.42-51-dev/include/bits/stdio2.h(362): error: linkage specification is incompatible with previous &quot;fread_unlocked&quot; (declared at line 756 of /nix/store/3s5wwsbvb03zznqqwx6ksmjwkmy7rjq0-glibc-2.42-51-dev/include/stdio.h)
  fread_unlocked (void * __restrict const __attribute__ ((__pass_object_size__ (0))) __ptr,
  ^

21 errors detected in the compilation of &quot;fs/share/xpra/cuda/BGRX_to_NV12.cu&quot;.

failed to rebuild the cuda kernels [&#x27;XRGB_to_NV12&#x27;, &#x27;XRGB_to_YUV444&#x27;, &#x27;BGRX_to_NV12&#x27;, &#x27;BGRX_to_YUV444&#x27;, &#x27;BGRX_to_RGB&#x27;, &#x27;RGBX_to_RGB&#x27;, &#x27;RGBA_to_RGBAP&#x27;, &#x27;BGRA_to_RGBAP&#x27;]</pre>
