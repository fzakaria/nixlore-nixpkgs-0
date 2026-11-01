From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libghostty-vt: 0.1.0-unstable-2026-08-06 -> 1.0.1
Date: Sun, 01 Nov 2026 19:39:35 +0000
Message-ID: <581882.c6562895166@nixpkgs.nixlore.dev>
In-Reply-To: <581882@nixpkgs.nixlore.dev>
References: <581882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581882#issuecomment-6562895166
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 581882`
Commit: `69c55f3d224db7cbeb794d1f5c8c1280c0115397`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- devenv

  ✅ 1 package built:

- libghostty-vt

---

devenv
<pre>     = note: to ignore the value produced by the macro, add a semicolon after the invocation of `bail`
     = warning: this was previously accepted by the compiler but is being phased out; it will become a hard error in a future release!
     = note: for more information, see issue #79813 &lt;https://github.com/rust-lang/rust/issues/79813&gt;
     = note: `#[warn(semicolon_in_expressions_from_non_local_macros)]` (part of `#[warn(future_incompatible)]`) on by default
     = note: this warning originates in the macro `miette::bail` (in Nightly builds, run with -Z macro-backtrace for more info)

error: linking with `/nix/store/r5ri78axx1qggkjq3vawywlzglg70b5w-gcc-wrapper-16.2.0/bin/cc` failed: exit status: 1
  |
  = note:  &quot;/nix/store/r5ri78axx1qggkjq3vawywlzglg70b5w-gcc-wrapper-16.2.0/bin/cc&quot; &quot;-m64&quot; &quot;&lt;2923 object files omitted&gt;&quot; &quot;-Wl,--as-needed&quot; &quot;-Wl,-Bstatic&quot; &quot;/build/source/target/x86_64-unknown-linux-gnu/release/deps/rustcggg37K/{libzstd_sys-9e3c05f677f1b75b,liblibz_ng_sys-8f4793baef3e66c3,libblake3-fe858901d4604507,libaws_lc_sys-1d488b6fb68a4166,libring-0fdcfc6ae52d8734}.rlib&quot; &quot;&lt;sysroot&gt;/lib/rustlib/x86_64-unknown-linux-gnu/lib/libcompiler_builtins-*.rlib&quot; &quot;-Wl,-Bdynamic&quot; &quot;-lssl&quot; &quot;-lcrypto&quot; &quot;-lghostty-vt&quot; &quot;-lsqlite3&quot; &quot;-lnixstorec&quot; &quot;-lnixutilc&quot; &quot;-lnixflake&quot; &quot;-lnixcmd&quot; &quot;-lnixfetchers&quot; &quot;-lnixflakec&quot; &quot;-lgc&quot; &quot;-lpthread&quot; &quot;-ldl&quot; &quot;-lnixcmdc&quot; &quot;-lnixexprc&quot; &quot;-lnixfetchersc&quot; &quot;-lnixmainc&quot; &quot;-lnixstorec&quot; &quot;-lnixutilc&quot; &quot;-lgcc_s&quot; &quot;-lutil&quot; &quot;-lrt&quot; &quot;-lpthread&quot; &quot;-lm&quot; &quot;-ldl&quot; &quot;-lc&quot; &quot;-L&quot; &quot;/build/source/target/x86_64-unknown-linux-gnu/release/deps/rustcggg37K/raw-dylibs&quot; &quot;-Wl,--eh-frame-hdr&quot; &quot;-Wl,-z,noexecstack&quot; &quot;-L&quot; &quot;/build/source/target/x86_64-unknown-linux-gnu/release/build/blake3-94720fc8272565b7/out&quot; &quot;-L&quot; &quot;/build/source/target/x86_64-unknown-linux-gnu/release/build/aws-lc-sys-02c4c9af1fe3636a/out&quot; &quot;-L&quot; &quot;/build/source/target/x86_64-unknown-linux-gnu/release/build/ring-c93fef882806cf53/out&quot; &quot;-L&quot; &quot;/build/source/target/x86_64-unknown-linux-gnu/release/build/libz-ng-sys-610dab10d16c1d99/out/lib&quot; &quot;-L&quot; &quot;/build/source/target/x86_64-unknown-linux-gnu/release/build/zstd-sys-d689b0a859bba743/out&quot; &quot;-L&quot; &quot;/nix/store/xrzzvmqkmx68f6yj1hy16gjvc1r2bmr8-sqlite-3.53.3/lib&quot; &quot;-L&quot; &quot;/nix/store/xwpxhx0k619sk6x934827alg26kpaga8-nix-expr-c-2.35/lib&quot; &quot;-L&quot; &quot;/nix/store/2ywbfv8scfn406ws1irynm22ba7369gg-nix-store-c-2.35/lib&quot; &quot;-L&quot; &quot;/nix/store/4p334rwxgb0lbp6j95wa8rj1iphn6zgh-nix-util-c-2.35/lib&quot; &quot;-L&quot; &quot;/nix/store/p1cndqhl88k8bp29bilfigdz1mfqwy2k-nix-flake-c-2.35/lib&quot; &quot;-L&quot; &quot;/nix/store/583cxhy7csfh9d2ai748j2q00zrk54lh-nix-fetchers-c-2.35/lib&quot; &quot;-L&quot; &quot;/nix/store/f621cpaaawfr8csmlbajj3w0fxkd9781-boehm-gc-8.2.12/lib&quot; &quot;-L&quot; &quot;/nix/store/wj2w8c22pkp4qlwn82r2qcdnkgp06m18-nix-cmd-c-2.35/lib&quot; &quot;-L&quot; &quot;/nix/store/8bp6ys1y72b6qk1nxrnqadc9jrbqnisw-nix-main-c-2.35/lib&quot; &quot;-L&quot; &quot;/nix/store/lazac5vw20j0pyahzbaxz8z8hyf7m9zf-openssl-3.5.9/lib&quot; &quot;-L&quot; &quot;/nix/store/hb3xdnpr2m2fgvazp6m7mc4vcgjvvkqq-libghostty-vt-1.4.0/lib&quot; &quot;-L&quot; &quot;&lt;sysroot&gt;/lib/rustlib/x86_64-unknown-linux-gnu/lib&quot; &quot;-o&quot; &quot;/build/source/target/x86_64-unknown-linux-gnu/release/deps/devenv-654d4be6b7565c31&quot; &quot;-Wl,--gc-sections&quot; &quot;-pie&quot; &quot;-Wl,-z,relro,-z,now&quot; &quot;-Wl,-O1&quot; &quot;-nodefaultlibs&quot; &quot;/build/source/target/x86_64-unknown-linux-gnu/release/deps/devenv_audit_data.o&quot; &quot;-Wl,-u,AUDITABLE_VERSION_INFO&quot;
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: mold: error: undefined symbol: ghostty_render_state_colors_get
          &gt;&gt;&gt; referenced by devenv_shell.d5ccbcc0983520f2-cgu.00
          &gt;&gt;&gt;               /build/source/target/x86_64-unknown-linux-gnu/release/deps/devenv-654d4be6b7565c31.devenv_shell-80eebec71aeea89a.devenv_shell.d5ccbcc0983520f2-cgu.00.rcgu.o.rcgu.o:(&lt;devenv_shell::session::Renderer&gt;::render::&lt;alloc::boxed::Box&lt;dyn core::io::write::Write + core::marker::Send&gt;&gt;)
          &gt;&gt;&gt; referenced by devenv.f9e1763f481c69a3-cgu.06
          &gt;&gt;&gt;               /build/source/target/x86_64-unknown-linux-gnu/release/deps/devenv-654d4be6b7565c31.devenv.f9e1763f481c69a3-cgu.06.rcgu.o:(&lt;devenv_shell::session::Renderer&gt;::init_takeover::&lt;alloc::boxed::Box&lt;dyn core::io::write::Write + core::marker::Send&gt;&gt;)
          collect2: error: ld returned 1 exit status

warning: `devenv` (bin &quot;devenv&quot;) generated 1 warning
error: could not compile `devenv` (bin &quot;devenv&quot;) due to 1 previous error; 1 warning emitted</pre>
