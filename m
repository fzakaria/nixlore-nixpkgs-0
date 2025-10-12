From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radiance: drop
Date: Sun, 12 Oct 2025 14:15:04 +0000
Message-ID: <451240.c3394518474@nixpkgs.nixlore.dev>
In-Reply-To: <451240@nixpkgs.nixlore.dev>
References: <451240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451240#issuecomment-3394518474
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 451240`
Commit: [`d397fb4b38f7026b7568c92fc62fb0231775c839`](https://github.com/NixOS/nixpkgs/commit/d397fb4b38f7026b7568c92fc62fb0231775c839) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d397fb4b38f7026b7568c92fc62fb0231775c839..pull/451240/head))
Merge: [`5b3338d44ad6517f5904794fef682592cc9f2e38`](https://github.com/NixOS/nixpkgs/commit/5b3338d44ad6517f5904794fef682592cc9f2e38)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18444718404

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- radiance

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- radiance

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- radiance

---

Error logs: `x86_64-darwin`

radiance
<pre>    linked by target &quot;glrad&quot; in directory /nix/build/nix-8424-2541640491/source/src/util

-- Generating done (1.2s)
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_INSTALL_BINDIR
    CMAKE_INSTALL_DOCDIR
    CMAKE_INSTALL_INCLUDEDIR
    CMAKE_INSTALL_INFODIR
    CMAKE_INSTALL_LIBDIR
    CMAKE_INSTALL_LIBEXECDIR
    CMAKE_INSTALL_LOCALEDIR
    CMAKE_INSTALL_MANDIR
    CMAKE_INSTALL_SBINDIR
    CMAKE_POLICY_DEFAULT_CMP0025

CMake Generate step failed.  Build files cannot be regenerated correctly.</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- radiance

---

Error logs: `aarch64-darwin`

radiance
<pre>    linked by target &quot;glrad&quot; in directory /nix/build/nix-30977-479783760/source/src/util

-- Generating done (0.4s)
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_INSTALL_BINDIR
    CMAKE_INSTALL_DOCDIR
    CMAKE_INSTALL_INCLUDEDIR
    CMAKE_INSTALL_INFODIR
    CMAKE_INSTALL_LIBDIR
    CMAKE_INSTALL_LIBEXECDIR
    CMAKE_INSTALL_LOCALEDIR
    CMAKE_INSTALL_MANDIR
    CMAKE_INSTALL_SBINDIR
    CMAKE_POLICY_DEFAULT_CMP0025

CMake Generate step failed.  Build files cannot be regenerated correctly.</pre>
