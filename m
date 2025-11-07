From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geographiclib: 2.6 -> 2.7
Date: Fri, 07 Nov 2025 03:48:29 +0000
Message-ID: <459329.c3500559931@nixpkgs.nixlore.dev>
In-Reply-To: <459329@nixpkgs.nixlore.dev>
References: <459329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459329#issuecomment-3500559931
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 459329`
Commit: [`c1ef5db4a36de5268dd95d7bc7d296bed85452aa`](https://github.com/NixOS/nixpkgs/commit/c1ef5db4a36de5268dd95d7bc7d296bed85452aa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c1ef5db4a36de5268dd95d7bc7d296bed85452aa..pull/459329/head))
Merge: [`618a410b5e1e62e2143c8ec991b565ca6efe7f05`](https://github.com/NixOS/nixpkgs/commit/618a410b5e1e62e2143c8ec991b565ca6efe7f05)

Logs: https://github.com/sikmir/nixpkgs-review-gha/actions/runs/19157390657

---
### `x86_64-linux`

  :x: 1 package failed to build:

- supercell-wx

  :white_check_mark: 3 packages built:

- geographiclib
- geographiclib.dev
- geographiclib.doc

---

Error logs: `x86_64-linux`

supercell-wx
<pre>  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.

Call Stack (most recent call first):
  external/CMakeLists.txt:25 (include)

-- Generating done (0.6s)
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025
    FETCHCONTENT_SOURCE_DIR_TRACY

CMake Generate step failed.  Build files cannot be regenerated correctly.</pre>

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- geographiclib
- geographiclib.dev
- geographiclib.doc

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- geographiclib
- geographiclib.dev
- geographiclib.doc

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- geographiclib
- geographiclib.dev
- geographiclib.doc
