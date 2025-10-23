From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rpi-imager
Date: Thu, 23 Oct 2025 08:49:38 +0000
Message-ID: <454826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454826
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix-build -A rpi-imager`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/310733286

### Relevant log output

```console
-- Configuring incomplete, errors occurred!
error: builder for '/nix/store/1z3wziacybw6f04n4yrd8cv28252szg5-rpi-imager-1.9.6.drv' failed with exit code 1;
       last 25 log lines:
       > Package p11-kit-1 was not found in the pkg-config search path.
       > Perhaps you should add the directory containing `p11-kit-1.pc'
       > to the PKG_CONFIG_PATH environment variable
       > Package 'p11-kit-1', required by 'gnutls', not found
       > Package p11-kit-1 was not found in the pkg-config search path.
       > Perhaps you should add the directory containing `p11-kit-1.pc'
       > to the PKG_CONFIG_PATH environment variable
       > Package 'p11-kit-1', required by 'gnutls', not found
       > -- Found GnuTLS: /nix/store/dax6nypwbylg4cbp18mpgl6dpz7d09vc-gnutls-3.8.10/lib/libgnutls.so (found version "3.8.10")
       > -- Performing Test atomicbuiltin
       > -- Performing Test atomicbuiltin - Success
       > -- Performing Test HAVE_STDATOMIC
       > -- Performing Test HAVE_STDATOMIC - Success
       > -- Found OpenGL: /nix/store/as2rg79vk4z7frb7hy27nmadc3fp1a4j-libglvnd-1.7.0/lib/libOpenGL.so
       > udisks2 support enabled
       > CMake Error at /nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/lib/cmake/Qt6Core/Qt6CoreMacros.cmake:1146 (get_property):
       >   get_property could not find TARGET rpi-imager.  Perhaps it has not yet been
       >   created.
       > Call Stack (most recent call first):
       >   /nix/store/qld4r900hwnf2qq2pl6v1811zgpj4i51-qttools-6.10.0/lib/cmake/Qt6LinguistTools/Qt6LinguistToolsMacros.cmake:321 (_qt_internal_get_target_autogen_build_dir)
       >   /nix/store/qld4r900hwnf2qq2pl6v1811zgpj4i51-qttools-6.10.0/lib/cmake/Qt6LinguistTools/Qt6LinguistToolsMacros.cmake:976 (qt6_add_lupdate)
       >   CMakeLists.txt:667 (qt_add_lupdate)
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run:
         nix log /nix/store/1z3wziacybw6f04n4yrd8cv28252szg5-rpi-imager-1.9.6.drv
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.49, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source`



### Notify maintainers

@ymarkus
@anthonyroussel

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
GitHub: https://github.com/NixOS/nixpkgs/issues/454826
