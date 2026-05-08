From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] impression: 3.6.0 -> 3.7.0
Date: Fri, 08 May 2026 19:51:52 +0000
Message-ID: <509637.c4409395197@nixpkgs.nixlore.dev>
In-Reply-To: <509637@nixpkgs.nixlore.dev>
References: <509637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509637#issuecomment-4409395197
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 509637`
Commit: `6556e1e4a5abcb254bffee62b2a0bf41acf27f0b`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- impression

---

Error logs: `x86_64-linux`

impression
<pre>      - /nix/store/awj5amyd119zps3d34vqfssj0bcrk70z-graphene-1.10.8-dev/lib/pkgconfig
      - /nix/store/kdsp5nlyl57gkjpjjqz95k82nyqix906-pango-1.57.0-dev/lib/pkgconfig
      - /nix/store/ndr1qrjb4y4p66b51sf49x95mymmvr2l-harfbuzz-12.3.0-dev/lib/pkgconfig
      - /nix/store/6fbbmfpp3j9yd8yi4g1j2ajy987splhi-graphite2-1.3.14-dev/lib/pkgconfig
      - /nix/store/j2r44pjin96fxrw98i213yrpsvnmx1d6-libxft-2.3.9-dev/lib/pkgconfig
      - /nix/store/lzy227gr54781r8nwws22cw95rl3ji9k-wayland-1.24.0-dev/lib/pkgconfig
      - /nix/store/jmjmp6wkg646s4ii5znac68zxdj1p55h-vulkan-loader-1.4.341.0-dev/lib/pkgconfig
      - /nix/store/9kng62z4a2afxcs2kpfl8lkb1w0j4wh7-gsettings-desktop-schemas-49.1/share/pkgconfig
      - /nix/store/6j4lbsn5k0ymzjcf28fwj783zpjhb7r7-librsvg-2.61.4-dev/lib/pkgconfig
      - /nix/store/k4fqld0wqfws3ifkh9ypf6ihx4pd3853-gobject-introspection-1.86.0-dev/lib/pkgconfig
      - /nix/store/6xzs85s04k598dchdp1jmyia35ajwn6l-dbus-1.16.2-dev/lib/pkgconfig
      - /nix/store/x9vj62ciywxv47pc3xynfqbgnkhgd3f9-libadwaita-1.8.5.1-dev/lib/pkgconfig
      - /nix/store/dy64cxaygvmjfznysgxk501yds8jij6s-openssl-3.6.1-dev/lib/pkgconfig

  HINT: you may need to install a package such as glib-2.0, glib-2.0-dev or glib-2.0-devel.

warning: build failed, waiting for other jobs to finish...
FAILED: [code=101] src/impression
/nix/store/jjxngswsb214vb58qx485jhmilf0kxxy-coreutils-9.10/bin/env CARGO_HOME=/build/source/build/cargo-home /nix/store/z382dzkk7snk51ka6n4f3b953dcdm8fc-cargo-1.94.1/bin/cargo build --manifest-path /build/source/Cargo.toml --target-dir /build/source/build/src --release &amp;&amp; cp src/release/impression src/impression
ninja: build stopped: subcommand failed.</pre>
