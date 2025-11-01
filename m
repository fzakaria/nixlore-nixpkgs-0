From: "quotejericho" <quotejericho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: qgnomeplatform
Date: Sat, 01 Nov 2025 01:32:39 +0000
Message-ID: <457409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457409
X-GitHub-Login: quotejericho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Build with the latest nixpkgs 

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

https://hydra.nixos.org/build/311495667

### Relevant log output

```console
error: Cannot build '/nix/store/w7vlbgb26jb831q3xv0qvgdwhlcd45rp-qgnomeplatform-0.8.4.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/l4ad4crg9lgpx52ihpbyszcayjcdvzp6-qgnomeplatform-0.8.4
       Last 25 log lines:
       > 
       > CMake Error at src/decoration/CMakeLists.txt:12 (target_link_libraries):
       >   Target "qgnomeplatformdecoration" links to:
       >
       >     Qt6::GuiPrivate
       >
       >   but the target was not found.  Possible reasons include:
       >
       >     * There is a typo in the target name.
       >     * A find_package call is missing for an IMPORTED target.
       >     * An ALIAS target is missing.
       >
       >
       > 
       > -- Generating done (0.0s)
       > CMake Warning:
       >   Manually-specified variables were not used by the project:
       >
       >     BUILD_TESTING
       >     CMAKE_EXPORT_NO_PACKAGE_REGISTRY
       >     CMAKE_POLICY_DEFAULT_CMP0025
       >     QT_PLUGINS_DIR
       >
       > 
       > CMake Generate step failed.  Build files cannot be regenerated correctly.
       For full logs, run:
         nix log /nix/store/w7vlbgb26jb831q3xv0qvgdwhlcd45rp-qgnomeplatform-0.8.4.drv
error: Cannot build '/nix/store/cpymdn9mlvm43r8bs1wm1s1bf0c70134-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/pj5bbkyn0va07dmnhpybn8iyrkp4yaqi-system-path
error: Cannot build '/nix/store/p0n74k9ampb114n8wd4v26gc1wfyxx6x-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/gvy563s20kq0hv7rh5swvj63qbcj3xs8-system-path
error: Cannot build '/nix/store/q0m2g700difzalrllgqmqwn3nkml5h84-nixos-system-jericho-25.11.20251028.08dacfc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/5wyzcb92irr9w79yfskh6vbqq9qa69vc-nixos-system-jericho-25.11.20251028.08dacfc
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.53-cachyos, NixOS, 25.11 (Xantusia), 25.11.20251015.544961d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/rcsmdj802sk3w9l8m0b0bvdy0jiw2wgr-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/457409
