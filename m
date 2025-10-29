From: "ShyAssassin" <ShyAssassin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: 0.11.1 -> 0.12.2
Date: Wed, 29 Oct 2025 22:24:57 +0000
Message-ID: <428369.c3464497791@nixpkgs.nixlore.dev>
In-Reply-To: <428369@nixpkgs.nixlore.dev>
References: <428369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428369#issuecomment-3464497791
X-GitHub-Login: ShyAssassin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 428369`
Commit: `a3b71865cf81cc6199479cd830ad78358a1a96c2`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- supercell-wx

  :white_check_mark: 2 packages built:

- tracy (tracy-wayland)
- tracy-glfw

---

Error logs: `x86_64-linux`

supercell-wx
<pre>  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.

Call Stack (most recent call first):
  external/CMakeLists.txt:25 (include)

-- Generating done (0.4s)
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025
    FETCHCONTENT_SOURCE_DIR_TRACY

CMake Generate step failed.  Build files cannot be regenerated correctly.</pre>
