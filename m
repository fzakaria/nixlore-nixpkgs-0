From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostty{,-bin}: 1.1.3 -> 1.2.0
Date: Tue, 16 Sep 2025 07:50:28 +0000
Message-ID: <443221.c3296352164@nixpkgs.nixlore.dev>
In-Reply-To: <443221@nixpkgs.nixlore.dev>
References: <443221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443221#issuecomment-3296352164
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 443221`
Commit: `b3fd043d72839a569a085784e03e332fcd222358`

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- ghostty
- ghostty.man
- ghostty.shell_integration
- ghostty.terminfo
- ghostty.vim

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- ghostty
- ghostty.man
- ghostty.shell_integration
- ghostty.terminfo
- ghostty.vim

---
### `x86_64-darwin`

  :white_check_mark: 5 packages built:

- ghostty-bin
- ghostty-bin.man
- ghostty-bin.shell_integration
- ghostty-bin.terminfo
- ghostty-bin.vim

---
### `aarch64-darwin`

  :white_check_mark: 5 packages built:

- ghostty-bin
- ghostty-bin.man
- ghostty-bin.shell_integration
- ghostty-bin.terminfo
- ghostty-bin.vim

---

Error logs: `aarch64-linux`

ghostty
<pre>NO_COLOR=1 pkg-config gtk4-wayland --cflags --libs
NO_COLOR=1 pkg-config graphene-gobject-1.0 --cflags --libs
NO_COLOR=1 pkg-config cairo-gobject --cflags --libs
NO_COLOR=1 pkg-config pangocairo --cflags --libs
NO_COLOR=1 pkg-config pango --cflags --libs
NO_COLOR=1 pkg-config harfbuzz-gobject --cflags --libs
NO_COLOR=1 pkg-config gmodule-2.0 --cflags --libs
NO_COLOR=1 pkg-config gdk-pixbuf-2.0 --cflags --libs
/nix/store/ilpzihsg7avag4a0z4arwgkzar3h5jzq-zig-0.14.1/bin/zig build-exe @/build/source/.zig-cache/args/79b606857e407f1c5d7ac8cba991afd61d32f3cd351b23df2ee02e8781c33e53
install
+- install ghostty
   +- zig build-exe ghostty ReleaseFast native-native failure
error: the following command terminated unexpectedly:
/nix/store/ilpzihsg7avag4a0z4arwgkzar3h5jzq-zig-0.14.1/bin/zig build-exe @/build/source/.zig-cache/args/79b606857e407f1c5d7ac8cba991afd61d32f3cd351b23df2ee02e8781c33e53
Build Summary: 154/157 steps succeeded; 1 failed
install transitive failure
+- install ghostty transitive failure
   +- zig build-exe ghostty ReleaseFast native-native failure
error: the following build command failed with exit code 1:
/build/source/.zig-cache/o/d228cf842e770f9a5f206f2e0d9b7a63/build /nix/store/ilpzihsg7avag4a0z4arwgkzar3h5jzq-zig-0.14.1/bin/zig /nix/store/ilpzihsg7avag4a0z4arwgkzar3h5jzq-zig-0.14.1/lib/zig /build/source /build/source/.zig-cache /build/tmp.2Fh3PlYyZ8 --seed 0x8416a4eb -Z76550eaa050f7d19 -Dcpu=baseline -Doptimize=ReleaseFast --color off --system -Dversion-string=1.2.0 -fsys=glslang --search-prefix /nix/store/7fxg13l7zr7v4wpzm9r5vhkd9fgpb153-glslang-15.4.0 --verbose</pre>
