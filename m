From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azahar: 2123.4.1 -> 2124
Date: Thu, 15 Jan 2026 18:13:45 +0000
Message-ID: <480378.c3756228204@nixpkgs.nixlore.dev>
In-Reply-To: <480378@nixpkgs.nixlore.dev>
References: <480378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480378#issuecomment-3756228204
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 480378`
Commit: [`500cef1039b32b30b1f13e4522fc466fc0081c6d`](https://github.com/NixOS/nixpkgs/commit/500cef1039b32b30b1f13e4522fc466fc0081c6d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/500cef1039b32b30b1f13e4522fc466fc0081c6d..pull/480378/head))
Merge: [`7da5d52ffb051faff383d0af770d867131dc5cfa`](https://github.com/NixOS/nixpkgs/commit/7da5d52ffb051faff383d0af770d867131dc5cfa)

Logs: https://github.com/marcin-serwin/nixpkgs-review-gha/actions/runs/21040918125

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- azahar

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- azahar

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- azahar

---

Error logs: `x86_64-darwin`

azahar
<pre>
    Qt6::GuiPrivate

  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.

-- Generating done (8.4s)
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    QT_OPTIONAL_TOOLS_PATH

CMake Generate step failed.  Build files cannot be regenerated correctly.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- azahar

---

Error logs: `aarch64-darwin`

azahar
<pre>
    Qt6::GuiPrivate

  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.

-- Generating done (1.1s)
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    QT_OPTIONAL_TOOLS_PATH

CMake Generate step failed.  Build files cannot be regenerated correctly.</pre>
