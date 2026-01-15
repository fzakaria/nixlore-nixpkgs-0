From: "kamil-szatkowski" <kamil-szatkowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: hyprlandPlugins.hy3
Date: Thu, 15 Jan 2026 23:09:34 +0000
Message-ID: <480513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480513
X-GitHub-Login: kamil-szatkowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

nix-shell -p hyprlandPlugins.hy3

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
In file included from /nix/store/h3n17gc2hm0czjxm5bik9rx3xkfqvc5g-hyprland-0.53.1-dev/include/hyprland/src/desktop/view/Window.hpp:21,
                 from /nix/store/h3n17gc2hm0czjxm5bik9rx3xkfqvc5g-hyprland-0.53.1-dev/include/hyprland/src/Compositor.hpp:10,
                 from /build/source/src/Hy3Layout.cpp:7:
/nix/store/h3n17gc2hm0czjxm5bik9rx3xkfqvc5g-hyprland-0.53.1-dev/include/hyprland/src/protocols/types/ContentType.hpp:3:10: fatal error: content-type-v1.hpp: No such file or directory
    3 | #include "content-type-v1.hpp"
      |          ^~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hy3.dir/build.make:107: CMakeFiles/hy3.dir/src/Hy3Layout.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
In file included from /nix/store/h3n17gc2hm0czjxm5bik9rx3xkfqvc5g-hyprland-0.53.1-dev/include/hyprland/src/desktop/view/Window.hpp:21,
                 from /nix/store/h3n17gc2hm0czjxm5bik9rx3xkfqvc5g-hyprland-0.53.1-dev/include/hyprland/src/Compositor.hpp:10,
                 from /build/source/src/dispatchers.cpp:3:
/nix/store/h3n17gc2hm0czjxm5bik9rx3xkfqvc5g-hyprland-0.53.1-dev/include/hyprland/src/protocols/types/ContentType.hpp:3:10: fatal error: content-type-v1.hpp: No such file or directory
    3 | #include "content-type-v1.hpp"
      |          ^~~~~~~~~~~~~~~~~~~~~
compilation terminated.
In file included from /nix/store/h3n17gc2hm0czjxm5bik9rx3xkfqvc5g-hyprland-0.53.1-dev/include/hyprland/src/desktop/view/Window.hpp:21,
                 from /nix/store/h3n17gc2hm0czjxm5bik9rx3xkfqvc5g-hyprland-0.53.1-dev/include/hyprland/src/Compositor.hpp:10,
                 from /build/source/src/main.cpp:1:
/nix/store/h3n17gc2hm0czjxm5bik9rx3xkfqvc5g-hyprland-0.53.1-dev/include/hyprland/src/protocols/types/ContentType.hpp:3:10: fatal error: content-type-v1.hpp: No such file or directory
    3 | #include "content-type-v1.hpp"
      |          ^~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hy3.dir/build.make:93: CMakeFiles/hy3.dir/src/dispatchers.cpp.o] Error 1
make[2]: *** [CMakeFiles/hy3.dir/build.make:79: CMakeFiles/hy3.dir/src/main.cpp.o] Error 1
In file included from /nix/store/h3n17gc2hm0czjxm5bik9rx3xkfqvc5g-hyprland-0.53.1-dev/include/hyprland/src/desktop/view/Window.hpp:21,
                 from /nix/store/h3n17gc2hm0czjxm5bik9rx3xkfqvc5g-hyprland-0.53.1-dev/include/hyprland/src/Compositor.hpp:10,
                 from /build/source/src/Hy3Node.cpp:6:
/nix/store/h3n17gc2hm0czjxm5bik9rx3xkfqvc5g-hyprland-0.53.1-dev/include/hyprland/src/protocols/types/ContentType.hpp:3:10: fatal error: content-type-v1.hpp: No such file or directory
    3 | #include "content-type-v1.hpp"
      |          ^~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hy3.dir/build.make:121: CMakeFiles/hy3.dir/src/Hy3Node.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hy3.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
error: Cannot build '/nix/store/jaqg4a11pq607ffsjni7sapnhfjw34wa-hy3-0.53.0.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/9m04gjmj16q395hqizjan9vz93l45a4y-hy3-0.53.0
       Last 25 log lines:
       >                  from /nix/store/h3n17gc2hm0czjxm5bik9rx3xkfqvc5g-hyprland-0.53.1-dev/include/hyprland/src/Compositor.hpp:10,
       >                  from /build/source/src/dispatchers.cpp:3:
       > /nix/store/h3n17gc2hm0czjxm5bik9rx3xkfqvc5g-hyprland-0.53.1-dev/include/hyprland/src/protocols/types/ContentType.hpp:3:10: fatal error: content-type-v1.hpp: No such file or directory
       >     3 | #include "content-type-v1.hpp"
       >       |          ^~~~~~~~~~~~~~~~~~~~~
       > compilation terminated.
       > In file included from /nix/store/h3n17gc2hm0czjxm5bik9rx3xkfqvc5g-hyprland-0.53.1-dev/include/hyprland/src/desktop/view/Window.hpp:21,
       >                  from /nix/store/h3n17gc2hm0czjxm5bik9rx3xkfqvc5g-hyprland-0.53.1-dev/include/hyprland/src/Compositor.hpp:10,
       >                  from /build/source/src/main.cpp:1:
       > /nix/store/h3n17gc2hm0czjxm5bik9rx3xkfqvc5g-hyprland-0.53.1-dev/include/hyprland/src/protocols/types/ContentType.hpp:3:10: fatal error: content-type-v1.hpp: No such file or directory
       >     3 | #include "content-type-v1.hpp"
       >       |          ^~~~~~~~~~~~~~~~~~~~~
       > compilation terminated.
       > make[2]: *** [CMakeFiles/hy3.dir/build.make:93: CMakeFiles/hy3.dir/src/dispatchers.cpp.o] Error 1
       > make[2]: *** [CMakeFiles/hy3.dir/build.make:79: CMakeFiles/hy3.dir/src/main.cpp.o] Error 1
       > In file included from /nix/store/h3n17gc2hm0czjxm5bik9rx3xkfqvc5g-hyprland-0.53.1-dev/include/hyprland/src/desktop/view/Window.hpp:21,
       >                  from /nix/store/h3n17gc2hm0czjxm5bik9rx3xkfqvc5g-hyprland-0.53.1-dev/include/hyprland/src/Compositor.hpp:10,
       >                  from /build/source/src/Hy3Node.cpp:6:
       > /nix/store/h3n17gc2hm0czjxm5bik9rx3xkfqvc5g-hyprland-0.53.1-dev/include/hyprland/src/protocols/types/ContentType.hpp:3:10: fatal error: content-type-v1.hpp: No such file or directory
       >     3 | #include "content-type-v1.hpp"
       >       |          ^~~~~~~~~~~~~~~~~~~~~
       > compilation terminated.
       > make[2]: *** [CMakeFiles/hy3.dir/build.make:121: CMakeFiles/hy3.dir/src/Hy3Node.cpp.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hy3.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
       For full logs, run:
         nix log /nix/store/jaqg4a11pq607ffsjni7sapnhfjw34wa-hy3-0.53.0.drv
```

### Additional context

Probably still related: https://github.com/NixOS/nixpkgs/pull/475077#issuecomment-3696907649

Previous [issue](https://github.com/NixOS/nixpkgs/issues/475993) occurred before package was updated but now this happens. I am using distributed build to offload build process to homelab.





### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.58, NixOS, 26.05 (Yarara), 26.05.20260115.7ced29c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-24.05"`
 - nixpkgs: `/nix/store/aifbh7nqfkx62l3d8p7a80hphhn8qa8n-source`

### Notify maintainers

@aacebedo  @JohnRTitor 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/480513
