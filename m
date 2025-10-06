From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zigfetch: init at 0.23.0
Date: Mon, 06 Oct 2025 14:00:48 +0000
Message-ID: <448939.c3371828450@nixpkgs.nixlore.dev>
In-Reply-To: <448939@nixpkgs.nixlore.dev>
References: <448939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448939#issuecomment-3371828450
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448939`
Commit: [`06b8ad1435830753562e4de5f1505c55ddb67b9d`](https://github.com/NixOS/nixpkgs/commit/06b8ad1435830753562e4de5f1505c55ddb67b9d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/06b8ad1435830753562e4de5f1505c55ddb67b9d..pull/448939/head))
Merge: [`8b755712368f5054a23c62c72be535878fe53470`](https://github.com/NixOS/nixpkgs/commit/8b755712368f5054a23c62c72be535878fe53470)

Logs: https://github.com/matteo-pacini/nixpkgs-review-gha/actions/runs/18283178881

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zigfetch

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zigfetch

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- zigfetch

---

Error logs: `aarch64-darwin`

zigfetch
<pre>warning: Unrecognized C flag from NIX_CFLAGS_COMPILE: -fmacro-prefix-map=/nix/store/zzn2cvbh4gs4zvyv9p52kclqqvqrfb5x-libcxx-19.1.2+apple-sdk-15.5=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libcxx-19.1.2+apple-sdk-15.5
warning: Unrecognized C flag from NIX_CFLAGS_COMPILE: -fmacro-prefix-map=/nix/store/pmdfyg9p1khj6lr7ag3bk977nzr3b224-compiler-rt-libc-21.1.1-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-compiler-rt-libc-21.1.1-dev
warning: Unrecognized C flag from NIX_CFLAGS_COMPILE: -fmacro-prefix-map=/nix/store/xqqn9ly12k9c56634yjs4v2vfgg69lkd-pciutils-3.14.0=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-pciutils-3.14.0
warning: Unrecognized C flag from NIX_CFLAGS_COMPILE: -fmacro-prefix-map=/nix/store/srzyrjf2877dpf5bcik2cdjs9ncbj9vq-libiconv-109-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libiconv-109-dev
warning: Unrecognized C flag from NIX_CFLAGS_COMPILE: -fmacro-prefix-map=/nix/store/h78d83qjaks35k9i7ilrxr5kj3p1gl8b-libresolv-83-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libresolv-83-dev
warning: Unrecognized C flag from NIX_CFLAGS_COMPILE: -fmacro-prefix-map=/nix/store/5wp7szks03dgggwsshrlf8vr2n2km3a9-libsbuf-14.1.0-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libsbuf-14.1.0-dev
warning: Unrecognized C flag from NIX_CFLAGS_COMPILE: -fmacro-prefix-map=/nix/store/0a0cdvyh733k8x3qzmq227lvif49y31g-cups-headers-2.4.14=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-cups-headers-2.4.14
error: unable to find framework &#x27;CoreFoundation&#x27;. searched paths:  none
error: unable to find framework &#x27;IOKit&#x27;. searched paths:  none

error: the following command exited with error code 1:
/nix/store/ajisdf8wkhxw4kdw9szgim55m2xn2qjb-zig-0.15.1/bin/zig build-exe -OReleaseSafe -target native-native -mcpu baseline -Mroot=/nix/build/nix-10396-2692810238/source/src/main.zig -framework CoreFoundation -framework IOKit --cache-dir .zig-cache --global-cache-dir /nix/build/nix-10396-2692810238/tmp.ZZkXXKbnVX --name zigfetch --zig-lib-dir /nix/store/ajisdf8wkhxw4kdw9szgim55m2xn2qjb-zig-0.15.1/lib/zig/ --listen=-

Build Summary: 0/3 steps succeeded; 1 failed
install transitive failure
+- install zigfetch transitive failure
   +- compile exe zigfetch ReleaseSafe native-native failure

error: the following build command failed with exit code 1:
.zig-cache/o/d5d34ff2b133860a0d38ded7a741e7b7/build /nix/store/ajisdf8wkhxw4kdw9szgim55m2xn2qjb-zig-0.15.1/bin/zig /nix/store/ajisdf8wkhxw4kdw9szgim55m2xn2qjb-zig-0.15.1/lib/zig /nix/build/nix-10396-2692810238/source .zig-cache /nix/build/nix-10396-2692810238/tmp.ZZkXXKbnVX --seed 0x6fb1d77 -Z56e43134ec9d1fed -j3 -Dcpu=baseline --release=safe --verbose</pre>
