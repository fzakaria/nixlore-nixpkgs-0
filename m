From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostty: limit the amount of build cores
Date: Thu, 25 Sep 2025 15:04:25 +0000
Message-ID: <446056.c3334632157@nixpkgs.nixlore.dev>
In-Reply-To: <446056@nixpkgs.nixlore.dev>
References: <446056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446056#issuecomment-3334632157
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 446056`
Commit: `5dfa5c8c81d7115a65ecd34990d1011350ee2f77`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- ghostty
- ghostty.man
- ghostty.shell_integration
- ghostty.terminfo
- ghostty.vim

---

Error logs: `x86_64-linux`

ghostty
<pre>NO_COLOR=1 pkg-config gtk4-wayland --cflags --libs
NO_COLOR=1 pkg-config graphene-gobject-1.0 --cflags --libs
NO_COLOR=1 pkg-config cairo-gobject --cflags --libs
NO_COLOR=1 pkg-config pangocairo --cflags --libs
NO_COLOR=1 pkg-config pango --cflags --libs
NO_COLOR=1 pkg-config harfbuzz-gobject --cflags --libs
NO_COLOR=1 pkg-config gmodule-2.0 --cflags --libs
NO_COLOR=1 pkg-config gdk-pixbuf-2.0 --cflags --libs
/nix/store/7sh77qdzh69644yw7i7s38iihci042q1-zig-0.14.1/bin/zig build-exe @/build/source/.zig-cache/args/c63a57624e650c2fd1a5ba23c5e008585cf336ef2636b410284eb2004824c008
install
+- install ghostty
   +- zig build-exe ghostty ReleaseFast native-native failure
error: the following command terminated unexpectedly:
/nix/store/7sh77qdzh69644yw7i7s38iihci042q1-zig-0.14.1/bin/zig build-exe @/build/source/.zig-cache/args/c63a57624e650c2fd1a5ba23c5e008585cf336ef2636b410284eb2004824c008
Build Summary: 154/157 steps succeeded; 1 failed
install transitive failure
+- install ghostty transitive failure
   +- zig build-exe ghostty ReleaseFast native-native failure
error: the following build command failed with exit code 1:
/build/source/.zig-cache/o/c9a5e930a5cb7ccee2a097127e8ca132/build /nix/store/7sh77qdzh69644yw7i7s38iihci042q1-zig-0.14.1/bin/zig /nix/store/7sh77qdzh69644yw7i7s38iihci042q1-zig-0.14.1/lib/zig /build/source /build/source/.zig-cache /build/tmp.m5BuaY6vBm --seed 0x7f4844da -Ze720b2ef844882b5 -Dcpu=baseline -Doptimize=ReleaseFast --color off --system -Dversion-string=1.2.0 -fsys=glslang --search-prefix /nix/store/cyjg0acqk1nr186a5p6sqzfgbsyzp9zg-glslang-15.4.0 -j24 --verbose</pre>
