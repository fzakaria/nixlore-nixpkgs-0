From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.226.5 -> 0.228.0
Date: Wed, 11 Mar 2026 16:39:03 +0000
Message-ID: <498940.c4040542346@nixpkgs.nixlore.dev>
In-Reply-To: <498940@nixpkgs.nixlore.dev>
References: <498940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498940#issuecomment-4040542346
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 498940`
Commit: `0448cd48ca7c73dd498cb03f2346945d8061ec62`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- zed-editor
- zed-editor-fhs
- zed-editor.remote_server

---

Error logs: `x86_64-linux`

zed-editor
<pre>      - /nix/store/dszpfwzkz14xd19bwm2yhs3cbvkpw88s-zstd-1.5.7-dev/lib/pkgconfig
      - /nix/store/n1dpdbrj2s14l02b822jql8kc238zxh7-fontconfig-2.17.1-dev/lib/pkgconfig
      - /nix/store/374f5mfap8y7i6rzc3qnq249ym1nxfdq-freetype-2.13.3-dev/lib/pkgconfig
      - /nix/store/f2zvkh7iizs8y2r443kv9c2vk4h2y90m-bzip2-1.0.8-dev/lib/pkgconfig
      - /nix/store/678ygbangkyc4yb5xm7qb4psfpk3vw4c-libpng-apng-1.6.55-dev/lib/pkgconfig
      - /nix/store/zw11j5a7rz1cfyqp1gncm0hsnwdhf54a-libgit2-1.9.2-dev/lib/pkgconfig
      - /nix/store/5j4mx4vckmmms2spy8x8kqjxcb12kpf5-sqlite-3.51.2-dev/lib/pkgconfig
      - /nix/store/x6kr59mlhbdayrids32q46rw5n231i5d-alsa-lib-1.2.15.1-dev/lib/pkgconfig
      - /nix/store/ixxx8nb52qxl25lix063rb35lk94p7r8-libxkbcommon-1.11.0-dev/lib/pkgconfig
      - /nix/store/blr5zdnxfckm1690cdx6anmh3s17sx5p-wayland-1.24.0-dev/lib/pkgconfig
      - /nix/store/lhzl3z3rgn2zif730ww2fyb1d8gfrnk1-libxcb-1.17.0-dev/lib/pkgconfig
      - /nix/store/3drkfkyzxfb9rcpnv1xy0nvdj78qngy8-libglvnd-1.7.0-dev/lib/pkgconfig
      - /nix/store/hppiap02zqbx9d3bh0xpzbmnp5ai2d11-libx11-1.8.12-dev/lib/pkgconfig
      - /nix/store/qh282gd7s1vyn3f6k0p5vxax579spbw6-xorgproto-2025.1/share/pkgconfig
      - /nix/store/7cxd1fc7plwpfr1k4l9d58xv46dingpw-libxext-1.3.7-dev/lib/pkgconfig
      - /nix/store/zbhrpx2wh8cvs8k638lgrnvgjfkyn92v-libxau-1.0.12-dev/lib/pkgconfig

  HINT: you may need to install a package such as glib-2.0, glib-2.0-dev or glib-2.0-devel.

warning: build failed, waiting for other jobs to finish...</pre>
