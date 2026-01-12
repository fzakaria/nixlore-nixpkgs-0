From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] odamex: 11.2.0 -> 12.1.0
Date: Mon, 12 Jan 2026 14:00:34 +0000
Message-ID: <479349.c3738702036@nixpkgs.nixlore.dev>
In-Reply-To: <479349@nixpkgs.nixlore.dev>
References: <479349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479349#issuecomment-3738702036
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unsure on the Darwin error at first glance.

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 479349`
Commit: [`c7a2a363dbe3846c771a181f922fdc5e5eb18eed`](https://github.com/NixOS/nixpkgs/commit/c7a2a363dbe3846c771a181f922fdc5e5eb18eed) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c7a2a363dbe3846c771a181f922fdc5e5eb18eed..pull/479349/head))
Merge: [`6344152c2da607f5e095f4b303a57cd953d7b5b0`](https://github.com/NixOS/nixpkgs/commit/6344152c2da607f5e095f4b303a57cd953d7b5b0)

Logs: https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/20921355794

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- odamex

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- odamex

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- odamex

---

Error logs: `x86_64-darwin`

odamex
<pre>-- Installing: /nix/build/nix-12931-1583218687/source/build/libraries/local/include/FL/Fl_Pack.H
-- Installing: /nix/build/nix-12931-1583218687/source/build/libraries/local/include/FL/Fl_Radio_Light_Button.H
-- Up-to-date: /nix/build/nix-12931-1583218687/source/build/libraries/local/include/FL
-- Installing: /nix/build/nix-12931-1583218687/source/build/libraries/local/include/FL/fl_config.h
-- Installing: /nix/build/nix-12931-1583218687/source/build/libraries/local/share/fltk/FLTK-Targets.cmake
-- Installing: /nix/build/nix-12931-1583218687/source/build/libraries/local/share/fltk/FLTK-Targets-release.cmake
-- Installing: /nix/build/nix-12931-1583218687/source/build/libraries/local/share/fltk/FLTKConfig.cmake
-- Installing: /nix/build/nix-12931-1583218687/source/build/libraries/local/share/fltk/FLTK-Functions.cmake
-- Installing: /nix/build/nix-12931-1583218687/source/build/libraries/local/bin/fltk-config
-- Installing: /nix/build/nix-12931-1583218687/source/build/libraries/local/share/man/man1/fluid.1
-- Installing: /nix/build/nix-12931-1583218687/source/build/libraries/local/share/man/man1/fltk-options.1
-- Installing: /nix/build/nix-12931-1583218687/source/build/libraries/local/share/man/man1/fltk-config.1
-- Installing: /nix/build/nix-12931-1583218687/source/build/libraries/local/share/man/man3/fltk.3
CMake Error at libraries/fltk-lib.cmake:37 (message):
  FLTK target not found.
Call Stack (most recent call first):
  libraries/CMakeLists.txt:143 (include)

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- odamex

---

Error logs: `aarch64-darwin`

odamex
<pre>-- Installing: /nix/build/nix-5454-3542546843/source/build/libraries/local/include/FL/Fl_Pack.H
-- Installing: /nix/build/nix-5454-3542546843/source/build/libraries/local/include/FL/Fl_Radio_Light_Button.H
-- Up-to-date: /nix/build/nix-5454-3542546843/source/build/libraries/local/include/FL
-- Installing: /nix/build/nix-5454-3542546843/source/build/libraries/local/include/FL/fl_config.h
-- Installing: /nix/build/nix-5454-3542546843/source/build/libraries/local/share/fltk/FLTK-Targets.cmake
-- Installing: /nix/build/nix-5454-3542546843/source/build/libraries/local/share/fltk/FLTK-Targets-release.cmake
-- Installing: /nix/build/nix-5454-3542546843/source/build/libraries/local/share/fltk/FLTKConfig.cmake
-- Installing: /nix/build/nix-5454-3542546843/source/build/libraries/local/share/fltk/FLTK-Functions.cmake
-- Installing: /nix/build/nix-5454-3542546843/source/build/libraries/local/bin/fltk-config
-- Installing: /nix/build/nix-5454-3542546843/source/build/libraries/local/share/man/man1/fluid.1
-- Installing: /nix/build/nix-5454-3542546843/source/build/libraries/local/share/man/man1/fltk-options.1
-- Installing: /nix/build/nix-5454-3542546843/source/build/libraries/local/share/man/man1/fltk-config.1
-- Installing: /nix/build/nix-5454-3542546843/source/build/libraries/local/share/man/man3/fltk.3
CMake Error at libraries/fltk-lib.cmake:37 (message):
  FLTK target not found.
Call Stack (most recent call first):
  libraries/CMakeLists.txt:143 (include)

-- Configuring incomplete, errors occurred!</pre>
