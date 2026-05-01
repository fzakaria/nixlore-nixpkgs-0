From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine{64, Wow}Packages.*: add aarch64 support
Date: Fri, 01 May 2026 23:22:36 +0000
Message-ID: <515625.c4362117313@nixpkgs.nixlore.dev>
In-Reply-To: <515625@nixpkgs.nixlore.dev>
References: <515625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515625#issuecomment-4362117313
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 515625`
Commit: [`91040c64de9beaf1d732f36277fee4c02bfad0a0`](https://github.com/NixOS/nixpkgs/commit/91040c64de9beaf1d732f36277fee4c02bfad0a0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/91040c64de9beaf1d732f36277fee4c02bfad0a0..pull/515625/head))
Merge: [`d5bf72a0bf744fa2c87dd17d63b6fb65ab116b07`](https://github.com/NixOS/nixpkgs/commit/d5bf72a0bf744fa2c87dd17d63b6fb65ab116b07)

Logs: https://github.com/liberodark/nixpkgs-review-gha/actions/runs/25234307239

---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- wine64Packages.staging
- wine64Packages.stagingFull

  :white_check_mark: 7 packages built:

- wine64 (wine64Packages.full, wine64Packages.stableFull)
- wine64Packages.base (wine64Packages.stable)
- wine64Packages.minimal
- wine64Packages.unstable
- wine64Packages.unstableFull
- wine64Packages.wayland
- wine64Packages.waylandFull

---

Error logs: `aarch64-linux`

wine64Packages.staging
<pre>aarch64-w64-mingw32-clang -c -o dlls/dhtmled.ocx/aarch64-windows/edit.o dlls/dhtmled.ocx/edit.c -Idlls/dhtmled.ocx -Iinclude -Iinclude/msvcrt \
  -D_UCRT -D__WINESRC__ -D__WINE_PE_BUILD -Wall -target aarch64-windows -fuse-ld=lld \
  --no-default-config -fno-strict-aliasing -Wempty-body -Wignored-qualifiers -Winit-self \
  -Wno-microsoft-enum-forward-reference -Wtype-limits -Wunused-but-set-parameter -Wvla \
  -Wwrite-strings -Wpointer-arith -ffunction-sections -ffp-exception-behavior=maytrap -gdwarf-4 \
  -Wdeclaration-after-statement -Wstrict-prototypes -Wabsolute-value -fasync-exceptions \
  -g -O2
aarch64-w64-mingw32-clang -c -o dlls/dhtmled.ocx/aarch64-windows/main.o dlls/dhtmled.ocx/main.c -Idlls/dhtmled.ocx -Iinclude -Iinclude/msvcrt \
  -D_UCRT -D__WINESRC__ -D__WINE_PE_BUILD -Wall -target aarch64-windows -fuse-ld=lld \
  --no-default-config -fno-strict-aliasing -Wempty-body -Wignored-qualifiers -Winit-self \
  -Wno-microsoft-enum-forward-reference -Wtype-limits -Wunused-but-set-parameter -Wvla \
  -Wwrite-strings -Wpointer-arith -ffunction-sections -ffp-exception-behavior=maytrap -gdwarf-4 \
  -Wdeclaration-after-statement -Wstrict-prototypes -Wabsolute-value -fasync-exceptions \
  -g -O2
dlls/dcomp/tests/dcomp.c:56:2: error: &quot;Unsupported architecture&quot;
   56 | #error &quot;Unsupported architecture&quot;
      |  ^
1 error generated.
make: *** [Makefile:51304: dlls/dcomp/tests/aarch64-windows/dcomp.o] Error 1
make: *** Waiting for unfinished jobs....</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
