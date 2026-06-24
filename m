From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sirius: remove cudaPackages.cudatoolkit
Date: Wed, 24 Jun 2026 07:09:14 +0000
Message-ID: <534828.c4786762523@nixpkgs.nixlore.dev>
In-Reply-To: <534828@nixpkgs.nixlore.dev>
References: <534828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534828#issuecomment-4786762523
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 534828 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `ff38cf20213982cb3db44c70f98998dd53733511`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- cp2k

  :white_check_mark: 3 packages built:

- python313Packages.sirius
- python314Packages.sirius
- sirius

---

cp2k
<pre>
  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.

-- Generating done (0.4s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CUDAToolkit_INCLUDE_DIR
    CUDA_HOST_COMPILER

CMake Generate step failed.  Build files cannot be regenerated correctly.</pre>
