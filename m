From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsCuda.suitesparse
Date: Sun, 06 Sep 2026 04:15:19 +0000
Message-ID: <560411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/560411
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

NIPKGS_ALLOW_UNFREE=1 nix-build -A pkgsCuda.suitesparse

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
CMake Error at CHOLMOD/CMakeLists.txt:580 (target_link_libraries):
  Target "CHOLMOD" links to:

    CUDA::nvrtc

  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.



CMake Error at CHOLMOD/CMakeLists.txt:585 (target_link_libraries):
  Target "CHOLMOD_static" links to:

    CUDA::nvrtc

  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.



CMake Error at SPQR/SPQRGPU/CMakeLists.txt:42 (target_link_libraries):
  Target "SPQR" links to:

    CUDA::nvrtc

  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.



CMake Error at SPQR/SPQRGPU/CMakeLists.txt:51 (target_link_libraries):
  Target "SPQR_static" links to:

    CUDA::nvrtc

  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.



CMake Error at SPQR/GPURuntime/CMakeLists.txt:79 (target_link_libraries):
  Target "GPURuntime" links to:

    CUDA::nvrtc

  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.



CMake Error at SPQR/GPURuntime/CMakeLists.txt:120 (target_link_libraries):
  Target "GPURuntime_static" links to:

    CUDA::nvrtc

  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.



CMake Error at SPQR/GPUQREngine/CMakeLists.txt:106 (target_link_libraries):
  Target "GPUQREngine" links to:

    CUDA::nvrtc

  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.



CMake Error at SPQR/GPUQREngine/CMakeLists.txt:150 (target_link_libraries):
  Target "GPUQREngine_static" links to:

    CUDA::nvrtc

  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.



-- Generating done (0.6s)
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CUDAToolkit_INCLUDE_DIR
    CUDA_HOST_COMPILER


CMake Generate step failed.  Build files cannot be regenerated correctly.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.3, NixOS, 26.11 (Zokor), 26.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.2`
 - nixpkgs: `/nix/store/dgl0m61l12l94psyr98mlyz7r48mkjnx-source`


### Notify maintainers

@joe-saronic @GaetanLepage 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/560411
