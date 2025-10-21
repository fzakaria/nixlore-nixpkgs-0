From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {gpclient,gpauth}: update 2.4.1 -> 2.4.6
Date: Tue, 21 Oct 2025 12:48:59 +0000
Message-ID: <454150.c3426443889@nixpkgs.nixlore.dev>
In-Reply-To: <454150@nixpkgs.nixlore.dev>
References: <454150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454150#issuecomment-3426443889
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 454150`
Commit: `110aad5bfe66d2dd9bc2d3979bc7ca25469fb6f6`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- gpclient

  :white_check_mark: 1 package built:

- gpauth

---
### `aarch64-linux`

  :x: 1 package failed to build:

- gpclient

  :white_check_mark: 1 package built:

- gpauth

---
### `x86_64-darwin`

  :white_check_mark: 2 packages built:

- gpauth
- gpclient

---
### `aarch64-darwin`

  :white_check_mark: 2 packages built:

- gpauth
- gpclient

---

Error logs: `x86_64-linux`

gpclient
<pre>  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_SYSROOT_DIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR
  cargo:warning=
  pkg-config exited with status code 1
  &gt; PKG_CONFIG_PATH=/nix/store/a1gli4f3bxr17721a5617g9dqbiqz21d-openconnect-9.12-unstable-2025-01-14-dev/lib/pkgconfig:/nix/store/4vm27ldxmphlgyj3vf1h7dlgvj5hvj0w-openssl-3.6.0-dev/lib/pkgconfig:/nix/store/ly2cp9lbsbds7qkn04098svwc5m64yvv-glib-2.84.4-dev/lib/pkgconfig:/nix/store/hwqbid7b85dfdvyj0ckgi2c6a4ir653q-zlib-1.3.1-dev/lib/pkgconfig:/nix/store/z0hijbjl01x3xwqwmabddhj7l9nm7zy5-libffi-3.5.2-dev/lib/pkgconfig PKG_CONFIG_ALLOW_SYSTEM_CFLAGS=1 pkg-config --libs --cflags pango &#x27;pango &gt;= 1.40&#x27;

  The system library `pango` required by crate `pango-sys` was not found.
  The file `pango.pc` needs to be installed and the PKG_CONFIG_PATH environment variable must contain its parent directory.
  PKG_CONFIG_PATH contains the following:
      - /nix/store/a1gli4f3bxr17721a5617g9dqbiqz21d-openconnect-9.12-unstable-2025-01-14-dev/lib/pkgconfig
      - /nix/store/4vm27ldxmphlgyj3vf1h7dlgvj5hvj0w-openssl-3.6.0-dev/lib/pkgconfig
      - /nix/store/ly2cp9lbsbds7qkn04098svwc5m64yvv-glib-2.84.4-dev/lib/pkgconfig
      - /nix/store/hwqbid7b85dfdvyj0ckgi2c6a4ir653q-zlib-1.3.1-dev/lib/pkgconfig
      - /nix/store/z0hijbjl01x3xwqwmabddhj7l9nm7zy5-libffi-3.5.2-dev/lib/pkgconfig

  HINT: you may need to install a package such as pango, pango-dev or pango-devel.
</pre>

---

Error logs: `aarch64-linux`

gpclient
<pre>  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_aarch64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_aarch64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_SYSROOT_DIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR
  cargo:warning=
  pkg-config exited with status code 1
  &gt; PKG_CONFIG_PATH=/nix/store/4zpid6gik1hb499dr5471ln6mhd6pa7h-openconnect-9.12-unstable-2025-01-14-dev/lib/pkgconfig:/nix/store/zqjp5aj4fdr4r0hh09h37v867dmfh8gg-openssl-3.6.0-dev/lib/pkgconfig:/nix/store/40aa0k987cnm1wnwd3yzddq0zw91vgri-glib-2.84.4-dev/lib/pkgconfig:/nix/store/gf9gccpv89cpq9jii4w9105byp9rhby9-zlib-1.3.1-dev/lib/pkgconfig:/nix/store/b5g9cmbqlrqp7glr1zviwzh0khjbgh4v-libffi-3.5.2-dev/lib/pkgconfig PKG_CONFIG_ALLOW_SYSTEM_CFLAGS=1 pkg-config --libs --cflags cairo &#x27;cairo &gt;= 1.14&#x27;

  The system library `cairo` required by crate `cairo-sys-rs` was not found.
  The file `cairo.pc` needs to be installed and the PKG_CONFIG_PATH environment variable must contain its parent directory.
  PKG_CONFIG_PATH contains the following:
      - /nix/store/4zpid6gik1hb499dr5471ln6mhd6pa7h-openconnect-9.12-unstable-2025-01-14-dev/lib/pkgconfig
      - /nix/store/zqjp5aj4fdr4r0hh09h37v867dmfh8gg-openssl-3.6.0-dev/lib/pkgconfig
      - /nix/store/40aa0k987cnm1wnwd3yzddq0zw91vgri-glib-2.84.4-dev/lib/pkgconfig
      - /nix/store/gf9gccpv89cpq9jii4w9105byp9rhby9-zlib-1.3.1-dev/lib/pkgconfig
      - /nix/store/b5g9cmbqlrqp7glr1zviwzh0khjbgh4v-libffi-3.5.2-dev/lib/pkgconfig

  HINT: you may need to install a package such as cairo, cairo-dev or cairo-devel.

warning: build failed, waiting for other jobs to finish...</pre>
