From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: serious-sam-classic-vulkan
Date: Fri, 12 Sep 2025 12:20:22 +0000
Message-ID: <442359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442359
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

1. Run `nix build nixpkgs#serious-sam-classic-vulkan`
2. Get build error

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/307291870

### Relevant log output
```console
[ 83%] Building CXX object SamTSE/Sources/CMakeFiles/EngineMP.dir/Engine/Graphics/Gfx_Vulkan_Textures.cpp.o
In file included from /build/source/SamTSE/Sources/./Engine/Graphics/Vulkan/VulkanInclude.h:32,
                 from /build/source/SamTSE/Sources/Engine/Graphics/Adapter.cpp:27:
/nix/store/kqr3scfsa4gcizp8c5852x8dq1b2mbd6-vulkan-headers-1.4.321.0/include/vulkan/vulkan.h:52:10: fatal error: xcb/xcb.h: No such file or directory
   52 | #include <xcb/xcb.h>
      |          ^~~~~~~~~~~
compilation terminated.
make[2]: *** [SamTSE/Sources/CMakeFiles/EngineMP.dir/build.make:1256: SamTSE/Sources/CMakeFiles/EngineMP.dir/Engine/Graphics/Adapter.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
In file included from /build/source/SamTSE/Sources/./Engine/Graphics/Vulkan/VulkanInclude.h:32,
                 from /build/source/SamTSE/Sources/Engine/Graphics/Texture.cpp:49:
/nix/store/kqr3scfsa4gcizp8c5852x8dq1b2mbd6-vulkan-headers-1.4.321.0/include/vulkan/vulkan.h:52:10: fatal error: xcb/xcb.h: No such file or directory
   52 | #include <xcb/xcb.h>
      |          ^~~~~~~~~~~
compilation terminated.
make[2]: *** [SamTSE/Sources/CMakeFiles/EngineMP.dir/build.make:1368: SamTSE/Sources/CMakeFiles/EngineMP.dir/Engine/Graphics/Texture.cpp.o] Error 1
In file included from /build/source/SamTSE/Sources/./Engine/Graphics/Vulkan/VulkanInclude.h:32,
                 from /build/source/SamTSE/Sources/./Engine/Graphics/Vulkan/SvkMain.h:36,
                 from /build/source/SamTSE/Sources/Engine/Graphics/Gfx_Vulkan_Textures.cpp:19:
/nix/store/kqr3scfsa4gcizp8c5852x8dq1b2mbd6-vulkan-headers-1.4.321.0/include/vulkan/vulkan.h:52:10: fatal error: xcb/xcb.h: No such file or directory
   52 | #include <xcb/xcb.h>
      |          ^~~~~~~~~~~
compilation terminated.
make[2]: *** [SamTSE/Sources/CMakeFiles/EngineMP.dir/build.make:1438: SamTSE/Sources/CMakeFiles/EngineMP.dir/Engine/Graphics/Gfx_Vulkan_Textures.cpp.o] Error 1
In file included from /build/source/SamTSE/Sources/./Engine/Graphics/Vulkan/VulkanInclude.h:32,
                 from /build/source/SamTSE/Sources/./Engine/Graphics/Vulkan/SvkMain.h:36,
                 from /build/source/SamTSE/Sources/Engine/Graphics/Gfx_Vulkan.cpp:30:
/nix/store/kqr3scfsa4gcizp8c5852x8dq1b2mbd6-vulkan-headers-1.4.321.0/include/vulkan/vulkan.h:52:10: fatal error: xcb/xcb.h: No such file or directory
   52 | #include <xcb/xcb.h>
      |          ^~~~~~~~~~~
compilation terminated.
make[2]: *** [SamTSE/Sources/CMakeFiles/EngineMP.dir/build.make:1424: SamTSE/Sources/CMakeFiles/EngineMP.dir/Engine/Graphics/Gfx_Vulkan.cpp.o] Error 1
In file included from /build/source/SamTSE/Sources/./Engine/Rendering/Render_internal.h:23,
                 from /build/source/SamTSE/Sources/Engine/Light/LayerMaker.cpp:18:
/build/source/SamTSE/Sources/./Engine/Math/FixInt.h:39:29: warning: template-id not allowed for constructor in C++20 [-Wtemplate-id-cdtor]
   39 |   inline FixInt<iInt, iFrac>(void) {};
      |                             ^
/build/source/SamTSE/Sources/./Engine/Math/FixInt.h:39:29: note: remove the '< >'
/build/source/SamTSE/Sources/./Engine/Math/FixInt.h:41:29: warning: template-id not allowed for constructor in C++20 [-Wtemplate-id-cdtor]
   41 |   inline FixInt<iInt, iFrac>(const FixInt<iInt, iFrac> &x) { slHolder = x.slHolder; };
      |                             ^
/build/source/SamTSE/Sources/./Engine/Math/FixInt.h:41:29: note: remove the '< >'
/build/source/SamTSE/Sources/./Engine/Math/FixInt.h:43:30: warning: template-id not allowed for constructor in C++20 [-Wtemplate-id-cdtor]
   43 |   inline FixInt<iInt, iFrac>(SLONG sl) : slHolder(sl<<iFrac) {};
      |                              ^~~~~
/build/source/SamTSE/Sources/./Engine/Math/FixInt.h:43:30: note: remove the '< >'
/build/source/SamTSE/Sources/./Engine/Math/FixInt.h:44:30: warning: template-id not allowed for constructor in C++20 [-Wtemplate-id-cdtor]
   44 |   inline FixInt<iInt, iFrac>(ULONG ul) : slHolder((SLONG)(ul<<iFrac)) {};
      |                              ^~~~~
/build/source/SamTSE/Sources/./Engine/Math/FixInt.h:44:30: note: remove the '< >'
/build/source/SamTSE/Sources/./Engine/Math/FixInt.h:45:30: warning: template-id not allowed for constructor in C++20 [-Wtemplate-id-cdtor]
   45 |   inline FixInt<iInt, iFrac>(SWORD sw) : slHolder((SLONG)(sw<<iFrac)) {};
      |                              ^~~~~
/build/source/SamTSE/Sources/./Engine/Math/FixInt.h:45:30: note: remove the '< >'
/build/source/SamTSE/Sources/./Engine/Math/FixInt.h:46:30: warning: template-id not allowed for constructor in C++20 [-Wtemplate-id-cdtor]
   46 |   inline FixInt<iInt, iFrac>(UWORD uw) : slHolder((SLONG)(uw<<iFrac)) {};
      |                              ^~~~~
/build/source/SamTSE/Sources/./Engine/Math/FixInt.h:46:30: note: remove the '< >'
/build/source/SamTSE/Sources/./Engine/Math/FixInt.h:47:30: warning: template-id not allowed for constructor in C++20 [-Wtemplate-id-cdtor]
   47 |   inline FixInt<iInt, iFrac>(SBYTE sb) : slHolder((SLONG)(sb<<iFrac)) {};
      |                              ^~~~~
/build/source/SamTSE/Sources/./Engine/Math/FixInt.h:47:30: note: remove the '< >'
/build/source/SamTSE/Sources/./Engine/Math/FixInt.h:48:30: warning: template-id not allowed for constructor in C++20 [-Wtemplate-id-cdtor]
   48 |   inline FixInt<iInt, iFrac>(UBYTE ub) : slHolder((SLONG)(ub<<iFrac)) {};
      |                              ^~~~~
/build/source/SamTSE/Sources/./Engine/Math/FixInt.h:48:30: note: remove the '< >'
/build/source/SamTSE/Sources/./Engine/Math/FixInt.h:52:29: warning: template-id not allowed for constructor in C++20 [-Wtemplate-id-cdtor]
   52 |   inline FixInt<iInt, iFrac>(float f)  : slHolder((SLONG)(f*(1L<<iFrac))) {};
      |                             ^
/build/source/SamTSE/Sources/./Engine/Math/FixInt.h:52:29: note: remove the '< >'
/build/source/SamTSE/Sources/./Engine/Math/FixInt.h:53:29: warning: template-id not allowed for constructor in C++20 [-Wtemplate-id-cdtor]
   53 |   inline FixInt<iInt, iFrac>(double f) : slHolder((SLONG)(f*(1L<<iFrac))) {};
      |                             ^
/build/source/SamTSE/Sources/./Engine/Math/FixInt.h:53:29: note: remove the '< >'
/build/source/SamTSE/Sources/./Engine/Math/FixInt.h:55:30: warning: template-id not allowed for constructor in C++20 [-Wtemplate-id-cdtor]
   55 |   inline FixInt<iInt, iFrac>(SLONG slNewHolder, int iDummy) : slHolder(slNewHolder) {};
      |                              ^~~~~
/build/source/SamTSE/Sources/./Engine/Math/FixInt.h:55:30: note: remove the '< >'
In file included from /build/source/SamTSE/Sources/Engine/Light/LayerMixer.cpp:27:
/build/source/SamTSE/Sources/./Engine/Math/FixInt.h:39:29: warning: template-id not allowed for constructor in C++20 [-Wtemplate-id-cdtor]
   39 |   inline FixInt<iInt, iFrac>(void) {};
      |                             ^
/build/source/SamTSE/Sources/./Engine/Math/FixInt.h:39:29: note: remove the '< >'
/build/source/SamTSE/Sources/./Engine/Math/FixInt.h:41:29: warning: template-id not allowed for constructor in C++20 [-Wtemplate-id-cdtor]
   41 |   inline FixInt<iInt, iFrac>(const FixInt<iInt, iFrac> &x) { slHolder = x.slHolder; };
      |                             ^
/build/source/SamTSE/Sources/./Engine/Math/FixInt.h:41:29: note: remove the '< >'
/build/source/SamTSE/Sources/./Engine/Math/FixInt.h:43:30: warning: template-id not allowed for constructor in C++20 [-Wtemplate-id-cdtor]
   43 |   inline FixInt<iInt, iFrac>(SLONG sl) : slHolder(sl<<iFrac) {};
      |                              ^~~~~
/build/source/SamTSE/Sources/./Engine/Math/FixInt.h:43:30: note: remove the '< >'
/build/source/SamTSE/Sources/./Engine/Math/FixInt.h:44:30: warning: template-id not allowed for constructor in C++20 [-Wtemplate-id-cdtor]
   44 |   inline FixInt<iInt, iFrac>(ULONG ul) : slHolder((SLONG)(ul<<iFrac)) {};
      |                              ^~~~~
/build/source/SamTSE/Sources/./Engine/Math/FixInt.h:44:30: note: remove the '< >'
/build/source/SamTSE/Sources/./Engine/Math/FixInt.h:45:30: warning: template-id not allowed for constructor in C++20 [-Wtemplate-id-cdtor]
   45 |   inline FixInt<iInt, iFrac>(SWORD sw) : slHolder((SLONG)(sw<<iFrac)) {};
      |                              ^~~~~
/build/source/SamTSE/Sources/./Engine/Math/FixInt.h:45:30: note: remove the '< >'
/build/source/SamTSE/Sources/./Engine/Math/FixInt.h:46:30: warning: template-id not allowed for constructor in C++20 [-Wtemplate-id-cdtor]
   46 |   inline FixInt<iInt, iFrac>(UWORD uw) : slHolder((SLONG)(uw<<iFrac)) {};
      |                              ^~~~~
/build/source/SamTSE/Sources/./Engine/Math/FixInt.h:46:30: note: remove the '< >'
/build/source/SamTSE/Sources/./Engine/Math/FixInt.h:47:30: warning: template-id not allowed for constructor in C++20 [-Wtemplate-id-cdtor]
   47 |   inline FixInt<iInt, iFrac>(SBYTE sb) : slHolder((SLONG)(sb<<iFrac)) {};
      |                              ^~~~~
/build/source/SamTSE/Sources/./Engine/Math/FixInt.h:47:30: note: remove the '< >'
/build/source/SamTSE/Sources/./Engine/Math/FixInt.h:48:30: warning: template-id not allowed for constructor in C++20 [-Wtemplate-id-cdtor]
   48 |   inline FixInt<iInt, iFrac>(UBYTE ub) : slHolder((SLONG)(ub<<iFrac)) {};
      |                              ^~~~~
/build/source/SamTSE/Sources/./Engine/Math/FixInt.h:48:30: note: remove the '< >'
/build/source/SamTSE/Sources/./Engine/Math/FixInt.h:52:29: warning: template-id not allowed for constructor in C++20 [-Wtemplate-id-cdtor]
   52 |   inline FixInt<iInt, iFrac>(float f)  : slHolder((SLONG)(f*(1L<<iFrac))) {};
      |                             ^
/build/source/SamTSE/Sources/./Engine/Math/FixInt.h:52:29: note: remove the '< >'
/build/source/SamTSE/Sources/./Engine/Math/FixInt.h:53:29: warning: template-id not allowed for constructor in C++20 [-Wtemplate-id-cdtor]
   53 |   inline FixInt<iInt, iFrac>(double f) : slHolder((SLONG)(f*(1L<<iFrac))) {};
      |                             ^
/build/source/SamTSE/Sources/./Engine/Math/FixInt.h:53:29: note: remove the '< >'
/build/source/SamTSE/Sources/./Engine/Math/FixInt.h:55:30: warning: template-id not allowed for constructor in C++20 [-Wtemplate-id-cdtor]
   55 |   inline FixInt<iInt, iFrac>(SLONG slNewHolder, int iDummy) : slHolder(slNewHolder) {};
      |                              ^~~~~
/build/source/SamTSE/Sources/./Engine/Math/FixInt.h:55:30: note: remove the '< >'
make[1]: *** [CMakeFiles/Makefile2:784: SamTSE/Sources/CMakeFiles/EngineMP.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.5-cachyos, NixOS, 25.11 (Xantusia), 25.11.20250910.ab0f360`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/9rfm3gjhphdvi7qnzdsi7piw1gi4c8vp-source`

### Notify maintainers

@l0b0

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/442359
