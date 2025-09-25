From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostty: limit the amount of build cores
Date: Thu, 25 Sep 2025 21:14:05 +0000
Message-ID: <446056.c3335964580@nixpkgs.nixlore.dev>
In-Reply-To: <446056@nixpkgs.nixlore.dev>
References: <446056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446056#issuecomment-3335964580
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 446056`
Commit: `b6766fe05c5990c3bbc43243f943f8f7cf05936a`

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
/nix/store/7sh77qdzh69644yw7i7s38iihci042q1-zig-0.14.1/bin/zig build-exe @/build/source/.zig-cache/args/4e14a0c885de956d8f17c29a673a5268aba8fcfb2a09849f55239225fe44e17c
install
+- install ghostty
   +- zig build-exe ghostty ReleaseFast native-native failure
error: the following command terminated unexpectedly:
/nix/store/7sh77qdzh69644yw7i7s38iihci042q1-zig-0.14.1/bin/zig build-exe @/build/source/.zig-cache/args/4e14a0c885de956d8f17c29a673a5268aba8fcfb2a09849f55239225fe44e17c
Build Summary: 154/157 steps succeeded; 1 failed
install transitive failure
+- install ghostty transitive failure
   +- zig build-exe ghostty ReleaseFast native-native failure
error: the following build command failed with exit code 1:
/build/source/.zig-cache/o/473a71b8d0ca97c5c78e7496946748dc/build /nix/store/7sh77qdzh69644yw7i7s38iihci042q1-zig-0.14.1/bin/zig /nix/store/7sh77qdzh69644yw7i7s38iihci042q1-zig-0.14.1/lib/zig /build/source /build/source/.zig-cache /build/tmp.mb1eyJUP5k --seed 0xb8b4ee82 -Z73fa03b31b69dfd7 -Dcpu=baseline -Doptimize=ReleaseFast --color off --system -Dversion-string=1.2.0 -fsys=glslang --search-prefix /nix/store/cyjg0acqk1nr186a5p6sqzfgbsyzp9zg-glslang-15.4.0 -j16 --verbose</pre>
