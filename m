From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostty: limit the amount of build cores
Date: Thu, 25 Sep 2025 15:40:57 +0000
Message-ID: <446056.c3334797687@nixpkgs.nixlore.dev>
In-Reply-To: <446056@nixpkgs.nixlore.dev>
References: <446056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446056#issuecomment-3334797687
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 446056`
Commit: `429c48e2a62c02d5e92ad7bb1e0087d75cf50840`

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- ghostty
- ghostty.man
- ghostty.shell_integration
- ghostty.terminfo
- ghostty.vim

  :white_check_mark: 1 package built:

- nixpkgs-manual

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
/nix/store/ilpzihsg7avag4a0z4arwgkzar3h5jzq-zig-0.14.1/bin/zig build-exe @/build/source/.zig-cache/args/ea5af3d6daad594c61beb5917ee46d616c4d20b1f4f44822b59e8e7523e9477f
install
+- install ghostty
   +- zig build-exe ghostty ReleaseFast native-native failure
error: the following command terminated unexpectedly:
/nix/store/ilpzihsg7avag4a0z4arwgkzar3h5jzq-zig-0.14.1/bin/zig build-exe @/build/source/.zig-cache/args/ea5af3d6daad594c61beb5917ee46d616c4d20b1f4f44822b59e8e7523e9477f
Build Summary: 154/157 steps succeeded; 1 failed
install transitive failure
+- install ghostty transitive failure
   +- zig build-exe ghostty ReleaseFast native-native failure
error: the following build command failed with exit code 1:
/build/source/.zig-cache/o/eec229b1f8bb9f00e165fd2d494bab17/build /nix/store/ilpzihsg7avag4a0z4arwgkzar3h5jzq-zig-0.14.1/bin/zig /nix/store/ilpzihsg7avag4a0z4arwgkzar3h5jzq-zig-0.14.1/lib/zig /build/source /build/source/.zig-cache /build/tmp.6AA9tMHdTv --seed 0xcfc3f440 -Z34691887ebfc6d50 -Dcpu=baseline -Doptimize=ReleaseFast --color off --system -Dversion-string=1.2.0 -fsys=glslang --search-prefix /nix/store/7fxg13l7zr7v4wpzm9r5vhkd9fgpb153-glslang-15.4.0 -j24 --verbose</pre>
