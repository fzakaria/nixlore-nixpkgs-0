From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vacask: init at 0.3.3
Date: Thu, 06 Aug 2026 12:54:21 +0000
Message-ID: <549836.c5204886065@nixpkgs.nixlore.dev>
In-Reply-To: <549836@nixpkgs.nixlore.dev>
References: <549836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549836#issuecomment-5204886065
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#549836](https://github.com/NixOS/nixpkgs/pull/549836)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 549836`
Commit: [`6b5d54f7f5ac6ea3100308da9f93c53d35714109`](https://github.com/NixOS/nixpkgs/commit/6b5d54f7f5ac6ea3100308da9f93c53d35714109) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6b5d54f7f5ac6ea3100308da9f93c53d35714109..pull/549836/head))
Merge: [`e5b5a92845b7e1f4feafa43e7521327f3726218b`](https://github.com/NixOS/nixpkgs/commit/e5b5a92845b7e1f4feafa43e7521327f3726218b)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/31095662671

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- openvaf
- vacask

---
### `aarch64-linux`

  :x: 1 package failed to build:

- vacask

  :white_check_mark: 1 package built:

- openvaf

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- vacask

  :white_check_mark: 1 package built:

- openvaf

---

Error logs: `aarch64-darwin`

vacask
<pre>

-- Found BISON: /opt/bison/bin/bison (Required is at least version &quot;3.3&quot;)
CMake Error at /nix/store/np3zapl48xswin9n42a4823368jrinmm-cmake-4.3.4/share/cmake-4.3/Modules/FindFLEX.cmake:295 (message):
  Command &quot;/opt/flex/bin/flex --version&quot; failed with output:

Call Stack (most recent call first):
  CMakeLists.txt:186 (find_package)

-- Found FLEX: /opt/flex/bin/flex (Required is at least version &quot;2.6.4&quot;)
* Current build type is : Release
-- Extra OpenVAF options:
Python library path for testing: /nix/build/nix-3504-1164091377/source/build/lib/vacask/python
-- DEB package architecture: arm64
-- DEB package name: vacask_0.3.3_arm64.deb
-- CPACK package name: vacask_0.3.3_darwin-arm64
-- Configuring incomplete, errors occurred!</pre>
