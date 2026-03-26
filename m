From: "SPFabGerman" <SPFabGerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pdfslicer
Date: Thu, 26 Mar 2026 15:14:33 +0000
Message-ID: <503771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503771
X-GitHub-Login: SPFabGerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Add `pdfslicer` to `environment.systemPackages` and then run `nixos-rebuild`.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/324556611

### Relevant log output

```console
error: Cannot build '/nix/store/cc839vg97wv8gz6yqi58543730sph1kp-pdfslicer-1.8.8.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/46grjbv8l0xcbvqc2misvl17vb0xj8i3-pdfslicer-1.8.8
       Last 25 log lines:
       > [ 19%] Building CXX object src/backend/CMakeFiles/backend.dir/pdfsaver.cpp.o
       > [ 21%] Building CXX object src/backend/CMakeFiles/backend.dir/pagerenderer.cpp.o
       > [ 24%] Building CXX object src/backend/CMakeFiles/backend.dir/tempfile.cpp.o
       > In file included from /build/source/third-party/range-v3/include/meta/meta.hpp:20,
       >                  from /build/source/third-party/range-v3/include/range/v3/iterator/common_iterator.hpp:20,
       >                  from /build/source/third-party/range-v3/include/range/v3/core.hpp:17,
       >                  from /build/source/third-party/range-v3/include/range/v3/view/enumerate.hpp:17,
       >                  from /build/source/src/backend/document.cpp:21:
       > /build/source/third-party/range-v3/include/meta/meta_fwd.hpp:343:20: error: return-type-requirement is not a type-constraint
       >   343 |         { T{} } -> typename T::value_type;
       >       |                    ^~~~~~~~~~~~~~~~~~~~~~
       > In file included from /build/source/third-party/range-v3/include/meta/meta.hpp:20,
       >                  from /build/source/third-party/range-v3/include/range/v3/view/iota.hpp:22,
       >                  from /build/source/src/backend/pdfsaver.cpp:4:
       > /build/source/third-party/range-v3/include/meta/meta_fwd.hpp:343:20: error: return-type-requirement is not a type-constraint
       >   343 |         { T{} } -> typename T::value_type;
       >       |                    ^~~~~~~~~~~~~~~~~~~~~~
       > make[2]: *** [src/backend/CMakeFiles/backend.dir/build.make:121: src/backend/CMakeFiles/backend.dir/document.cpp.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > make[2]: *** [src/backend/CMakeFiles/backend.dir/build.make:149: src/backend/CMakeFiles/backend.dir/pdfsaver.cpp.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:543: src/backend/CMakeFiles/backend.dir/all] Error 2
       > make[1]: *** Waiting for unfinished jobs....
       > [ 26%] Linking CXX static library libfmt.a
       > [ 26%] Built target fmt
       > make: *** [Makefile:136: all] Error 2
       For full logs, run:
         nix log /nix/store/cc839vg97wv8gz6yqi58543730sph1kp-pdfslicer-1.8.8.drv
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.18, NixOS, 26.05 (Yarara), 26.05.20260318.b40629e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/ap9dpkyzikzzh04259wlsvha2mw455x4-source`

### Notify maintainers

@dotlambda 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/503771
