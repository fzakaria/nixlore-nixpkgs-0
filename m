From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elmerfem: use qt6Packages
Date: Wed, 20 Aug 2025 19:49:34 +0000
Message-ID: <434552.c3207865679@nixpkgs.nixlore.dev>
In-Reply-To: <434552@nixpkgs.nixlore.dev>
References: <434552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434552#issuecomment-3207865679
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 434552`

Logs: https://github.com/qbisi/nixpkgs-review-gha/actions/runs/17108490625

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- elmerfem

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- elmerfem

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- elmerfem

---

Error logs: `x86_64-darwin`

elmerfem
<pre>

CMake Error in ElmerGUI/Application/CMakeLists.txt:
  Found relative path while evaluating include directories of "ElmerGUI":

    "QWT_INCLUDE_DIR-NOTFOUND"

-- Generating done (7.0s)
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_OpenGL_GL_PREFERENCE
    CMAKE_POLICY_DEFAULT_CMP0025

CMake Generate step failed.  Build files cannot be regenerated correctly.</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- elmerfem

---

Error logs: `aarch64-darwin`

elmerfem
<pre>

CMake Error in ElmerGUI/Application/CMakeLists.txt:
  Found relative path while evaluating include directories of "ElmerGUI":

    "QWT_INCLUDE_DIR-NOTFOUND"

-- Generating done (1.1s)
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_OpenGL_GL_PREFERENCE
    CMAKE_POLICY_DEFAULT_CMP0025

CMake Generate step failed.  Build files cannot be regenerated correctly.</pre>
