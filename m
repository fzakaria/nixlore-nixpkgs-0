From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] umbriel, xdg-desktop-portal-umbriel, nixos/umbriel: init
Date: Fri, 21 Aug 2026 23:51:28 +0000
Message-ID: <555208.c5376571004@nixpkgs.nixlore.dev>
In-Reply-To: <555208@nixpkgs.nixlore.dev>
References: <555208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555208#issuecomment-5376571004
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 555208`
Commit: `034cf9f851700f06655b4beb36f7f88251d12719`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- umbriel

  :white_check_mark: 1 package built:

- xdg-desktop-portal-umbriel

---

umbriel
<pre>scenefx| Compiler for C supports arguments -Wno-missing-field-initializers: YES
scenefx| Compiler for C supports arguments -Wno-unused-parameter: YES
scenefx| Compiler for C supports arguments -fmacro-prefix-map=/prefix/to/hide=: YES
scenefx| Dependency wayland-server found: YES 1.26.0 (cached)
scenefx| Dependency wlroots-0.20 found: YES 0.20.2 (cached)
scenefx| Run-time dependency libdrm found: YES 2.4.134
scenefx| Run-time dependency xkbcommon found: YES 1.13.2
scenefx| Run-time dependency pixman-1 found: YES 0.46.4
scenefx| Library m found: YES
scenefx| Library rt found: YES
scenefx| Dependency wayland-protocols found: YES 1.49 (cached)
scenefx| Did not find CMake &#x27;cmake&#x27;
scenefx| Found CMake: NO
scenefx| Build-time dependency wayland-scanner found: NO (tried pkgconfig and cmake)
scenefx| Looking for a fallback subproject for the dependency wayland-scanner
scenefx| ERROR: Subproject wayland is buildable: NO

subprojects/scenefx/protocol/meson.build:8:22: ERROR: Neither a subproject directory nor a wayland.wrap file was found.

A full log can be found at /build/source/build/meson-logs/meson-log.txt</pre>
