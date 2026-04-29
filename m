From: "crueter" <crueter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Wed, 29 Apr 2026 19:37:19 +0000
Message-ID: <461881.c4346926902@nixpkgs.nixlore.dev>
In-Reply-To: <461881@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#issuecomment-4346926902
X-GitHub-Login: crueter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually looking further, it supports a lot more of the platform sets nixpkgs provides: https://github.com/NixOS/nixpkgs/blob/master/lib/systems/doubles.nix

Currently supported:
- aarch64-windows (uses MSYS2 CLANGARM64) - if MSVC is required for this platform set then this is not relevant, though MSVC comp support is planned
- x86_64-windows (uses MSYS2 MINGW64)
- i686-windows?
- aarch64-linux
- x86_64-linux
- 32-bit linux--not sure which specific flavor or how to check, libs contained in https://build.lwjgl.org/release/3.4.1/bin/lwjgl-freetype/lwjgl-freetype-natives-linux-arm32.jar will tell for certain
- aarch64-darwin
- x86_64-darwin

Currently unsupported but may see support in the future
- x86_64-freebsd ([open PR](https://github.com/PolyMC/meta-scripts/pull/38))
- riscv64-linux ([open PR](https://github.com/PolyMC/meta-scripts/pull/37))
- powerpc64le-linux (no open PR, but easy to add)

cc @hustlerone
