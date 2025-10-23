From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlroots_0_18: 0.18.2 -> 0.18.3
Date: Thu, 23 Oct 2025 15:40:49 +0000
Message-ID: <454868.c3437717217@nixpkgs.nixlore.dev>
In-Reply-To: <454868@nixpkgs.nixlore.dev>
References: <454868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454868#issuecomment-3437717217
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454868`
Commit: [`a247e882f84b6cfde66a93e81758d39b88c7999f`](https://github.com/NixOS/nixpkgs/commit/a247e882f84b6cfde66a93e81758d39b88c7999f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a247e882f84b6cfde66a93e81758d39b88c7999f..pull/454868/head))
Merge: [`330a55f7f5061ee9fa3e6f440cf55143e5ddae58`](https://github.com/NixOS/nixpkgs/commit/330a55f7f5061ee9fa3e6f440cf55143e5ddae58)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18752608022

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- kdePackages.waylib (qt6Packages.waylib)
- kdePackages.waylib.dev (qt6Packages.waylib.dev)

  :white_check_mark: 9 packages built:

- cagebreak
- cambalache
- casilda
- casilda.dev
- dwl
- dwl.man
- kdePackages.qwlroots (qt6Packages.qwlroots)
- wlroots_0_18
- wlroots_0_18.examples

---

Error logs: `x86_64-linux`

kdePackages.waylib
<pre>    Qt6::QuickPrivate

  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.

-- Generating done (0.2s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025

CMake Generate step failed.  Build files cannot be regenerated correctly.</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- kdePackages.waylib (qt6Packages.waylib)
- kdePackages.waylib.dev (qt6Packages.waylib.dev)

  :white_check_mark: 9 packages built:

- cagebreak
- cambalache
- casilda
- casilda.dev
- dwl
- dwl.man
- kdePackages.qwlroots (qt6Packages.qwlroots)
- wlroots_0_18
- wlroots_0_18.examples

---

Error logs: `aarch64-linux`

kdePackages.waylib
<pre>    Qt6::QuickPrivate

  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.

-- Generating done (0.2s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025

CMake Generate step failed.  Build files cannot be regenerated correctly.</pre>
