From: "aoli-al" <aoli-al@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains.jcef: fix missing cef_server
Date: Mon, 15 Dec 2025 01:33:52 +0000
Message-ID: <470840.c3652553312@nixpkgs.nixlore.dev>
In-Reply-To: <470840@nixpkgs.nixlore.dev>
References: <470840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470840#issuecomment-3652553312
X-GitHub-Login: aoli-al
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 470840`
Commit: [`880b18e23aa160c810cd91a4fd4ca94cceea77f8`](https://github.com/NixOS/nixpkgs/commit/880b18e23aa160c810cd91a4fd4ca94cceea77f8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/880b18e23aa160c810cd91a4fd4ca94cceea77f8..pull/470840/head))
Merge: [`def1ee21de5cfb5de586f504076451ac06f10324`](https://github.com/NixOS/nixpkgs/commit/def1ee21de5cfb5de586f504076451ac06f10324)

Logs: https://github.com/aoli-al/nixpkgs-review-gha/actions/runs/20216869905

---
### `x86_64-linux`

  :x: 1 package failed to build:

- animeko

  :white_check_mark: 22 packages built:

- jetbrains.aqua
- jetbrains.clion
- jetbrains.datagrip
- jetbrains.dataspell
- jetbrains.gateway
- jetbrains.goland
- jetbrains.idea-community (jetbrains.idea-community-src)
- jetbrains.idea-community-bin
- jetbrains.idea-ultimate
- jetbrains.jcef
- jetbrains.jdk
- jetbrains.jdk.debug
- jetbrains.mps
- jetbrains.phpstorm
- jetbrains.pycharm-community (jetbrains.pycharm-community-src)
- jetbrains.pycharm-community-bin
- jetbrains.pycharm-professional
- jetbrains.rider
- jetbrains.ruby-mine
- jetbrains.rust-rover
- jetbrains.webstorm
- jetbrains.writerside

---

Error logs: `x86_64-linux`

animeko
<pre>    libgbm.so.1 -&gt; found: /nix/store/pw8v6hlrg7lz2d3x115x3zy80bbhx1x9-mesa-libgbm-25.1.0/lib
setting RPATH to: /nix/store/p4fk8qb6cy0zs65j6h50rh9bs7hnsgif-libdrm-2.4.128/lib:/nix/store/pw8v6hlrg7lz2d3x115x3zy80bbhx1x9-mesa-libgbm-25.1.0/lib
searching for dependencies of /nix/store/h62s0v2ldvny3mxcxvlhc456bcj4ai08-animeko-5.2.0/lib/runtime/lib/libnewt_head.so
    libX11.so.6 -&gt; found: /nix/store/ja09m2gfni7pqk4bsrhjb8y9cq74rspp-libx11-1.8.12/lib
    libXrandr.so.2 -&gt; found: /nix/store/llr8wn0a3q8vfrg6i7vr2l2k66izm56a-libxrandr-1.5.4/lib
    libXcursor.so.1 -&gt; found: /nix/store/ldl1g8r8jfhjv4asb7zkr7ljpgk7q6dv-libxcursor-1.2.3/lib
    libXi.so.6 -&gt; found: /nix/store/xg9763xyrnkxhvqgvxdbfiwxnmz391rx-libxi-1.8.2/lib
setting RPATH to: /nix/store/ja09m2gfni7pqk4bsrhjb8y9cq74rspp-libx11-1.8.12/lib:/nix/store/llr8wn0a3q8vfrg6i7vr2l2k66izm56a-libxrandr-1.5.4/lib:/nix/store/ldl1g8r8jfhjv4asb7zkr7ljpgk7q6dv-libxcursor-1.2.3/lib:/nix/store/xg9763xyrnkxhvqgvxdbfiwxnmz391rx-libxi-1.8.2/lib
searching for dependencies of /nix/store/h62s0v2ldvny3mxcxvlhc456bcj4ai08-animeko-5.2.0/lib/runtime/lib/server/libjsig.so
searching for dependencies of /nix/store/h62s0v2ldvny3mxcxvlhc456bcj4ai08-animeko-5.2.0/lib/runtime/lib/server/libjvm.so
    libstdc++.so.6 -&gt; found: /nix/store/xm08aqdd7pxcdhm0ak6aqb1v7hw5q6ri-gcc-14.3.0-lib/lib
    libgcc_s.so.1 -&gt; found: /nix/store/shs2lyjm5yv7fmg4pwyvrlv9zr4macmv-gcc-14.3.0-libgcc/lib
setting RPATH to: /nix/store/xm08aqdd7pxcdhm0ak6aqb1v7hw5q6ri-gcc-14.3.0-lib/lib:/nix/store/shs2lyjm5yv7fmg4pwyvrlv9zr4macmv-gcc-14.3.0-libgcc/lib
auto-patchelf: 4 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libboost_filesystem.so.1.87.0 wanted by /nix/store/h62s0v2ldvny3mxcxvlhc456bcj4ai08-animeko-5.2.0/lib/runtime/lib/cef_server
error: auto-patchelf could not satisfy dependency libthrift.so.0.20.0 wanted by /nix/store/h62s0v2ldvny3mxcxvlhc456bcj4ai08-animeko-5.2.0/lib/runtime/lib/cef_server
error: auto-patchelf could not satisfy dependency libboost_atomic.so.1.87.0 wanted by /nix/store/h62s0v2ldvny3mxcxvlhc456bcj4ai08-animeko-5.2.0/lib/runtime/lib/cef_server
error: auto-patchelf could not satisfy dependency libboost_system.so.1.87.0 wanted by /nix/store/h62s0v2ldvny3mxcxvlhc456bcj4ai08-animeko-5.2.0/lib/runtime/lib/cef_server
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing=&quot;foo.so.1 bar.so etc.so&quot;`.</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- jetbrains.idea-community-src
- jetbrains.pycharm-community (jetbrains.pycharm-community-src)

  :white_check_mark: 20 packages built:

- jetbrains.aqua
- jetbrains.clion
- jetbrains.datagrip
- jetbrains.dataspell
- jetbrains.gateway
- jetbrains.goland
- jetbrains.idea-community (jetbrains.idea-community-bin)
- jetbrains.idea-ultimate
- jetbrains.jcef
- jetbrains.jdk
- jetbrains.jdk.debug
- jetbrains.mps
- jetbrains.phpstorm
- jetbrains.pycharm-community-bin
- jetbrains.pycharm-professional
- jetbrains.rider
- jetbrains.ruby-mine
- jetbrains.rust-rover
- jetbrains.webstorm
- jetbrains.writerside

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
