From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odamex: 11.1.1 -> 11.2.0
Date: Fri, 21 Nov 2025 15:15:49 +0000
Message-ID: <463674.c3563453250@nixpkgs.nixlore.dev>
In-Reply-To: <463674@nixpkgs.nixlore.dev>
References: <463674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463674#issuecomment-3563453250
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 463674`
Commit: [`8f95836f101fc452088caf8365241a3cb9ffe575`](https://github.com/NixOS/nixpkgs/commit/8f95836f101fc452088caf8365241a3cb9ffe575) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8f95836f101fc452088caf8365241a3cb9ffe575..pull/463674/head))
Merge: [`f3577493a59998ece77b48d6c908082f03221ec3`](https://github.com/NixOS/nixpkgs/commit/f3577493a59998ece77b48d6c908082f03221ec3)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/19574146404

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
<pre>-- Installing: /nix/build/nix-7111-3806402889/source/build/libraries/local/include/FL/Fl_Pack.H
-- Installing: /nix/build/nix-7111-3806402889/source/build/libraries/local/include/FL/Fl_Radio_Light_Button.H
-- Up-to-date: /nix/build/nix-7111-3806402889/source/build/libraries/local/include/FL
-- Installing: /nix/build/nix-7111-3806402889/source/build/libraries/local/include/FL/fl_config.h
-- Installing: /nix/build/nix-7111-3806402889/source/build/libraries/local/share/fltk/FLTK-Targets.cmake
-- Installing: /nix/build/nix-7111-3806402889/source/build/libraries/local/share/fltk/FLTK-Targets-release.cmake
-- Installing: /nix/build/nix-7111-3806402889/source/build/libraries/local/share/fltk/FLTKConfig.cmake
-- Installing: /nix/build/nix-7111-3806402889/source/build/libraries/local/share/fltk/FLTK-Functions.cmake
-- Installing: /nix/build/nix-7111-3806402889/source/build/libraries/local/bin/fltk-config
-- Installing: /nix/build/nix-7111-3806402889/source/build/libraries/local/share/man/man1/fluid.1
-- Installing: /nix/build/nix-7111-3806402889/source/build/libraries/local/share/man/man1/fltk-options.1
-- Installing: /nix/build/nix-7111-3806402889/source/build/libraries/local/share/man/man1/fltk-config.1
-- Installing: /nix/build/nix-7111-3806402889/source/build/libraries/local/share/man/man3/fltk.3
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
<pre>-- Installing: /nix/build/nix-7521-2974991123/source/build/libraries/local/include/FL/Fl_Pack.H
-- Installing: /nix/build/nix-7521-2974991123/source/build/libraries/local/include/FL/Fl_Radio_Light_Button.H
-- Up-to-date: /nix/build/nix-7521-2974991123/source/build/libraries/local/include/FL
-- Installing: /nix/build/nix-7521-2974991123/source/build/libraries/local/include/FL/fl_config.h
-- Installing: /nix/build/nix-7521-2974991123/source/build/libraries/local/share/fltk/FLTK-Targets.cmake
-- Installing: /nix/build/nix-7521-2974991123/source/build/libraries/local/share/fltk/FLTK-Targets-release.cmake
-- Installing: /nix/build/nix-7521-2974991123/source/build/libraries/local/share/fltk/FLTKConfig.cmake
-- Installing: /nix/build/nix-7521-2974991123/source/build/libraries/local/share/fltk/FLTK-Functions.cmake
-- Installing: /nix/build/nix-7521-2974991123/source/build/libraries/local/bin/fltk-config
-- Installing: /nix/build/nix-7521-2974991123/source/build/libraries/local/share/man/man1/fluid.1
-- Installing: /nix/build/nix-7521-2974991123/source/build/libraries/local/share/man/man1/fltk-options.1
-- Installing: /nix/build/nix-7521-2974991123/source/build/libraries/local/share/man/man1/fltk-config.1
-- Installing: /nix/build/nix-7521-2974991123/source/build/libraries/local/share/man/man3/fltk.3
CMake Error at libraries/fltk-lib.cmake:37 (message):
  FLTK target not found.
Call Stack (most recent call first):
  libraries/CMakeLists.txt:143 (include)

-- Configuring incomplete, errors occurred!</pre>
