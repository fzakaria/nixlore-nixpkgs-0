From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_latest.rust-out-of-tree-module: 0-unstable-2024-05-06 -> 0-unstable-2025-03-10
Date: Mon, 10 Nov 2025 04:24:32 +0000
Message-ID: <460119.c3509337777@nixpkgs.nixlore.dev>
In-Reply-To: <460119@nixpkgs.nixlore.dev>
References: <460119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460119#issuecomment-3509337777
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 460119`
Commit: [`54cb12d4b977b1e27f41d36f3d28cfb962a2fb1a`](https://github.com/NixOS/nixpkgs/commit/54cb12d4b977b1e27f41d36f3d28cfb962a2fb1a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/54cb12d4b977b1e27f41d36f3d28cfb962a2fb1a..pull/460119/head))
Merge: [`1b3d9768f8f4fbb3857569c9ed147c3e9a000b03`](https://github.com/NixOS/nixpkgs/commit/1b3d9768f8f4fbb3857569c9ed147c3e9a000b03)

Logs: https://github.com/magicquark/nixpkgs-review-gha/actions/runs/19220522556

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- linuxPackages.rust-out-of-tree-module (linuxKernel.packages.linux_6_12.rust-out-of-tree-module)
- linuxKernel.packages.linux_hardened.rust-out-of-tree-module (linuxKernel.packages.linux_6_12_hardened.rust-out-of-tree-module)
- linuxPackages_xanmod.rust-out-of-tree-module (linuxKernel.packages.linux_xanmod.rust-out-of-tree-module)

  :white_check_mark: 4 packages built:

- linuxPackages_latest.rust-out-of-tree-module (linuxKernel.packages.linux_6_17.rust-out-of-tree-module)
- linuxPackages_lqx.rust-out-of-tree-module (linuxKernel.packages.linux_lqx.rust-out-of-tree-module)
- linuxPackages_xanmod_latest.rust-out-of-tree-module (linuxKernel.packages.linux_xanmod_latest.rust-out-of-tree-module, linuxPackages_xanmod_stable.rust-out-of-tree-module)
- linuxPackages_zen.rust-out-of-tree-module (linuxKernel.packages.linux_zen.rust-out-of-tree-module)

---

Error logs: `x86_64-linux`

linuxPackages.rust-out-of-tree-module
<pre>   |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ not found in the crate root
   |
   = note: this error originates in the macro `$crate::print_macro` which comes from the expansion of the macro `pr_info` (in Nightly builds, run with -Z macro-backtrace for more info)

error[E0425]: cannot find value `__LOG_PREFIX` in the crate root
  --&gt; /build/source/rust_out_of_tree.rs:35:9
   |
35 |         pr_info!(&quot;Rust out-of-tree sample (exit)\n&quot;);
   |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ not found in the crate root
   |
   = note: this error originates in the macro `$crate::print_macro` which comes from the expansion of the macro `pr_info` (in Nightly builds, run with -Z macro-backtrace for more info)

error: aborting due to 4 previous errors

For more information about this error, try `rustc --explain E0425`.
make[3]: *** [/nix/store/rv4idiqbfgqljihy3s1hvs6xvpwlc69v-linux-6.12.57-dev/lib/modules/6.12.57/source/scripts/Makefile.build:284: /build/source/rust_out_of_tree.o] Error 1
make[2]: *** [/nix/store/rv4idiqbfgqljihy3s1hvs6xvpwlc69v-linux-6.12.57-dev/lib/modules/6.12.57/source/Makefile:1945: /build/source] Error 2
make[1]: *** [/nix/store/rv4idiqbfgqljihy3s1hvs6xvpwlc69v-linux-6.12.57-dev/lib/modules/6.12.57/source/Makefile:224: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/rv4idiqbfgqljihy3s1hvs6xvpwlc69v-linux-6.12.57-dev/lib/modules/6.12.57/build&#x27;
make: *** [Makefile:6: default] Error 2</pre>

linuxKernel.packages.linux_hardened.rust-out-of-tree-module
<pre>   |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ not found in the crate root
   |
   = note: this error originates in the macro `$crate::print_macro` which comes from the expansion of the macro `pr_info` (in Nightly builds, run with -Z macro-backtrace for more info)

error[E0425]: cannot find value `__LOG_PREFIX` in the crate root
  --&gt; /build/source/rust_out_of_tree.rs:35:9
   |
35 |         pr_info!(&quot;Rust out-of-tree sample (exit)\n&quot;);
   |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ not found in the crate root
   |
   = note: this error originates in the macro `$crate::print_macro` which comes from the expansion of the macro `pr_info` (in Nightly builds, run with -Z macro-backtrace for more info)

error: aborting due to 4 previous errors

For more information about this error, try `rustc --explain E0425`.
make[3]: *** [/nix/store/8vbny7y16lbynq67f3iqd821yl84kpyk-linux-hardened-6.12.56-dev/lib/modules/6.12.56-hardened1/source/scripts/Makefile.build:284: /build/source/rust_out_of_tree.o] Error 1
make[2]: *** [/nix/store/8vbny7y16lbynq67f3iqd821yl84kpyk-linux-hardened-6.12.56-dev/lib/modules/6.12.56-hardened1/source/Makefile:1945: /build/source] Error 2
make[1]: *** [/nix/store/8vbny7y16lbynq67f3iqd821yl84kpyk-linux-hardened-6.12.56-dev/lib/modules/6.12.56-hardened1/source/Makefile:224: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/8vbny7y16lbynq67f3iqd821yl84kpyk-linux-hardened-6.12.56-dev/lib/modules/6.12.56-hardened1/build&#x27;
make: *** [Makefile:6: default] Error 2</pre>

linuxPackages_xanmod.rust-out-of-tree-module
<pre>   |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ not found in the crate root
   |
   = note: this error originates in the macro `$crate::print_macro` which comes from the expansion of the macro `pr_info` (in Nightly builds, run with -Z macro-backtrace for more info)

error[E0425]: cannot find value `__LOG_PREFIX` in the crate root
  --&gt; /build/source/rust_out_of_tree.rs:35:9
   |
35 |         pr_info!(&quot;Rust out-of-tree sample (exit)\n&quot;);
   |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ not found in the crate root
   |
   = note: this error originates in the macro `$crate::print_macro` which comes from the expansion of the macro `pr_info` (in Nightly builds, run with -Z macro-backtrace for more info)

error: aborting due to 4 previous errors

For more information about this error, try `rustc --explain E0425`.
make[3]: *** [/nix/store/hy8rqy4kqgvw96srccy6b1nckx4602nc-linux-xanmod-6.12.57-dev/lib/modules/6.12.57-xanmod1/source/scripts/Makefile.build:284: /build/source/rust_out_of_tree.o] Error 1
make[2]: *** [/nix/store/hy8rqy4kqgvw96srccy6b1nckx4602nc-linux-xanmod-6.12.57-dev/lib/modules/6.12.57-xanmod1/source/Makefile:1943: /build/source] Error 2
make[1]: *** [/nix/store/hy8rqy4kqgvw96srccy6b1nckx4602nc-linux-xanmod-6.12.57-dev/lib/modules/6.12.57-xanmod1/source/Makefile:224: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/hy8rqy4kqgvw96srccy6b1nckx4602nc-linux-xanmod-6.12.57-dev/lib/modules/6.12.57-xanmod1/build&#x27;
make: *** [Makefile:6: default] Error 2</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- linuxPackages.rust-out-of-tree-module (linuxKernel.packages.linux_6_12.rust-out-of-tree-module)
- linuxKernel.packages.linux_hardened.rust-out-of-tree-module (linuxKernel.packages.linux_6_12_hardened.rust-out-of-tree-module)

  :white_check_mark: 1 package built:

- linuxPackages_latest.rust-out-of-tree-module (linuxKernel.packages.linux_6_17.rust-out-of-tree-module)

---

Error logs: `aarch64-linux`

linuxPackages.rust-out-of-tree-module
<pre>   |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ not found in the crate root
   |
   = note: this error originates in the macro `$crate::print_macro` which comes from the expansion of the macro `pr_info` (in Nightly builds, run with -Z macro-backtrace for more info)

error[E0425]: cannot find value `__LOG_PREFIX` in the crate root
  --&gt; /build/source/rust_out_of_tree.rs:35:9
   |
35 |         pr_info!(&quot;Rust out-of-tree sample (exit)\n&quot;);
   |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ not found in the crate root
   |
   = note: this error originates in the macro `$crate::print_macro` which comes from the expansion of the macro `pr_info` (in Nightly builds, run with -Z macro-backtrace for more info)

error: aborting due to 4 previous errors

For more information about this error, try `rustc --explain E0425`.
make[3]: *** [/nix/store/q91j7d24lbvlvgml285zdk922bnxc2ja-linux-6.12.57-dev/lib/modules/6.12.57/source/scripts/Makefile.build:284: /build/source/rust_out_of_tree.o] Error 1
make[2]: *** [/nix/store/q91j7d24lbvlvgml285zdk922bnxc2ja-linux-6.12.57-dev/lib/modules/6.12.57/source/Makefile:1945: /build/source] Error 2
make[1]: *** [/nix/store/q91j7d24lbvlvgml285zdk922bnxc2ja-linux-6.12.57-dev/lib/modules/6.12.57/source/Makefile:224: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/q91j7d24lbvlvgml285zdk922bnxc2ja-linux-6.12.57-dev/lib/modules/6.12.57/build&#x27;
make: *** [Makefile:6: default] Error 2</pre>

linuxKernel.packages.linux_hardened.rust-out-of-tree-module
<pre>   |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ not found in the crate root
   |
   = note: this error originates in the macro `$crate::print_macro` which comes from the expansion of the macro `pr_info` (in Nightly builds, run with -Z macro-backtrace for more info)

error[E0425]: cannot find value `__LOG_PREFIX` in the crate root
  --&gt; /build/source/rust_out_of_tree.rs:35:9
   |
35 |         pr_info!(&quot;Rust out-of-tree sample (exit)\n&quot;);
   |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ not found in the crate root
   |
   = note: this error originates in the macro `$crate::print_macro` which comes from the expansion of the macro `pr_info` (in Nightly builds, run with -Z macro-backtrace for more info)

error: aborting due to 4 previous errors

For more information about this error, try `rustc --explain E0425`.
make[3]: *** [/nix/store/l1dp64vq39gnmwhcjh91d3nxwqv6cikp-linux-hardened-6.12.56-dev/lib/modules/6.12.56-hardened1/source/scripts/Makefile.build:284: /build/source/rust_out_of_tree.o] Error 1
make[2]: *** [/nix/store/l1dp64vq39gnmwhcjh91d3nxwqv6cikp-linux-hardened-6.12.56-dev/lib/modules/6.12.56-hardened1/source/Makefile:1945: /build/source] Error 2
make[1]: *** [/nix/store/l1dp64vq39gnmwhcjh91d3nxwqv6cikp-linux-hardened-6.12.56-dev/lib/modules/6.12.56-hardened1/source/Makefile:224: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/l1dp64vq39gnmwhcjh91d3nxwqv6cikp-linux-hardened-6.12.56-dev/lib/modules/6.12.56-hardened1/build&#x27;
make: *** [Makefile:6: default] Error 2</pre>
