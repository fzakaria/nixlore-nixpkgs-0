From: "Videl" <Videl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lemonade-ai: init at 10.8.1, nixos/lemonade-ai: init
Date: Mon, 09 Mar 2026 21:09:41 +0000
Message-ID: <498314.c4026933703@nixpkgs.nixlore.dev>
In-Reply-To: <498314@nixpkgs.nixlore.dev>
References: <498314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498314#issuecomment-4026933703
X-GitHub-Login: Videl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 498314`
Commit: [`bf8365f13750c2d2794e02d8184b56ff2c8202fe`](https://github.com/NixOS/nixpkgs/commit/bf8365f13750c2d2794e02d8184b56ff2c8202fe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bf8365f13750c2d2794e02d8184b56ff2c8202fe..pull/498314/head))
Merge: [`e1284b264257775860ab08a8b6928e8753574ee9`](https://github.com/NixOS/nixpkgs/commit/e1284b264257775860ab08a8b6928e8753574ee9)

Logs: https://github.com/Videl/nixpkgs-review-gha/actions/runs/22874603970

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- lemonade-ai

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- lemonade-ai

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- lemonade-ai

---

Error logs: `x86_64-darwin`

lemonade-ai
<pre>Call Stack (most recent call first):
  /nix/store/y2l23rw0nmn0a0fiv6a63faxbwn1vvca-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:2384 (__FetchContent_Populate)
  CMakeLists.txt:249 (FetchContent_MakeAvailable)

-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Node.js or npm not found - Electron app build target disabled
-- Install Node.js to enable: https://nodejs.org/
-- Node.js or npm not found - Web app build target disabled
-- Configuring signing for Tray Application (lemonade-server)
-- === Lemonade Tray Application Configuration ===
-- Platform: Darwin
-- Compiler: Clang
-- Build type: Release
-- macOS tray support: PARTIAL (stub)
-- ===============================================
-- Release Build: Configuring Hardened Runtime Signing for Router
-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- lemonade-ai

---

Error logs: `aarch64-darwin`

lemonade-ai
<pre>Call Stack (most recent call first):
  /nix/store/nyj5c3998hrgrjs9ljn437kxvg9mfgsq-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:2384 (__FetchContent_Populate)
  CMakeLists.txt:249 (FetchContent_MakeAvailable)

-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Node.js or npm not found - Electron app build target disabled
-- Install Node.js to enable: https://nodejs.org/
-- Node.js or npm not found - Web app build target disabled
-- Configuring signing for Tray Application (lemonade-server)
-- === Lemonade Tray Application Configuration ===
-- Platform: Darwin
-- Compiler: Clang
-- Build type: Release
-- macOS tray support: PARTIAL (stub)
-- ===============================================
-- Release Build: Configuring Hardened Runtime Signing for Router
-- Configuring incomplete, errors occurred!</pre>
