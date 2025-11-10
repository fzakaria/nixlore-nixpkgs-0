From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openapi-generator-cli: 7.16.0 -> 7.17.0; add passthru.updateScript
Date: Mon, 10 Nov 2025 01:31:39 +0000
Message-ID: <457682.c3509091773@nixpkgs.nixlore.dev>
In-Reply-To: <457682@nixpkgs.nixlore.dev>
References: <457682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457682#issuecomment-3509091773
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 457682`
Commit: `f2d23ab872907ce9cae13158eaaf83b652f5a5f6`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- warpgate

  :white_check_mark: 1 package built:

- openapi-generator-cli

---
### `aarch64-linux`

  :x: 1 package failed to build:

- warpgate

  :white_check_mark: 1 package built:

- openapi-generator-cli

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- openapi-generator-cli

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- openapi-generator-cli

---

Error logs: `aarch64-linux`

warpgate
<pre>   Compiling filetime v0.2.25
   Compiling notify-types v2.0.0
   Compiling pathdiff v0.2.3
   Compiling config v0.15.11
   Compiling notify v8.0.0
   Compiling warpgate-protocol-mysql v0.17.0 (/build/source/warpgate-protocol-mysql)
   Compiling rcgen v0.13.2
   Compiling warpgate-protocol-http v0.17.0 (/build/source/warpgate-protocol-http)
   Compiling warpgate-protocol-postgres v0.17.0 (/build/source/warpgate-protocol-postgres)
   Compiling tracing-log v0.2.0
   Compiling sd-notify v0.4.5
   Compiling warpgate v0.17.0 (/build/source/warpgate)

thread &#x27;main&#x27; panicked at cargo-auditable/src/rustc_wrapper.rs:109:39:
called `Option::unwrap()` on a `None` value
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
error: could not compile `warpgate` (bin &quot;warpgate&quot;)

Caused by:
  process didn&#x27;t exit successfully: `/nix/store/ql558md2n5fdxydk6jkg4sw9ypg01c1w-cargo-auditable-0.6.5/bin/cargo-auditable rustc --crate-name warpgate --edition=2021 warpgate/src/main.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts,future-incompat --crate-type bin --emit=dep-info,link -C opt-level=3 -C panic=abort -C lto --cfg &#x27;feature=&quot;default&quot;&#x27; --cfg &#x27;feature=&quot;mysql&quot;&#x27; --cfg &#x27;feature=&quot;postgres&quot;&#x27; --cfg &#x27;feature=&quot;sqlite&quot;&#x27; --check-cfg &#x27;cfg(docsrs,test)&#x27; --check-cfg &#x27;cfg(feature, values(&quot;default&quot;, &quot;mysql&quot;, &quot;postgres&quot;, &quot;sqlite&quot;, &quot;tokio-console&quot;))&#x27; -C metadata=0909814249fb58a4 -C extra-filename=-6a19f53a00b74690 --out-dir /build/source/target/aarch64-unknown-linux-gnu/release/deps --target aarch64-unknown-linux-gnu -C linker=/nix/store/hl19vrjrc54fvmwzp6391252j3ygnhja-gcc-wrapper-14.3.0/bin/cc -L dependency=/build/source/target/aarch64-unknown-linux-gnu/release/deps -L dependency=/build/source/target/release/deps --extern ansi_term=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libansi_term-0237ac956079219e.rlib --extern anyhow=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libanyhow-476a83a5cf6e743c.rlib --extern async_trait=/build/source/target/release/deps/libasync_trait-ea4baa72e6e79591.so --extern bytes=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libbytes-b20cce6fbd386ec7.rlib --extern clap=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libclap-5c08af9be0f52d43.rlib --extern config=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libconfig-5e89b061f0173dd4.rlib --extern console=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libconsole-f53cae311b4d856c.rlib --extern data_encoding=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libdata_encoding-33df166164252f3d.rlib --extern dialoguer=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libdialoguer-4c445c57351d72f6.rlib --extern enum_dispatch=/build/source/target/release/deps/libenum_dispatch-d48e6d2f2337922d.so --extern futures=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libfutures-a39c1b43e2623408.rlib --extern notify=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libnotify-45f26c8fc5eb8a02.rlib --extern rcgen=/build/source/target/aarch64-unknown-linux-gnu/release/deps/librcgen-c86a6161eaebce05.rlib --extern reqwest=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libreqwest-5f353cb7a25e5225.rlib --extern rustls=/build/source/target/aarch64-unknown-linux-gnu/release/deps/librustls-ac8b1b04fe74a429.rlib --extern schemars=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libschemars-68c54a3e3804babc.rlib --extern sd_notify=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libsd_notify-63a2f0826f8298cd.rlib --extern sea_orm=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libsea_orm-633d001c4db022d8.rlib --extern serde_json=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libserde_json-02cc4b78cc17280a.rlib --extern serde_yaml=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libserde_yaml-1dd257cd6e9bf0cd.rlib --extern time=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtime-e21aa698e9fde60d.rlib --extern tokio=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtokio-84812aafb331870f.rlib --extern tracing=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtracing-a48719dc55b2f6c9.rlib --extern tracing_log=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtracing_log-2cbbcf3763d29eb1.rlib --extern tracing_subscriber=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtracing_subscriber-48ceed91d2b01fd7.rlib --extern uuid=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libuuid-26077d3a44611395.rlib --extern warpgate_admin=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libwarpgate_admin-d507c2c339801d23.rlib --extern warpgate_common=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libwarpgate_common-9c60c1e45569f50a.rlib --extern warpgate_core=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libwarpgate_core-d93abd517525dde4.rlib --extern warpgate_db_entities=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libwarpgate_db_entities-28564741f38860fe.rlib --extern warpgate_protocol_http=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libwarpgate_protocol_http-bfcc7214130e3e70.rlib --extern warpgate_protocol_mysql=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libwarpgate_protocol_mysql-6f93394b28ad15f2.rlib --extern warpgate_protocol_postgres=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libwarpgate_protocol_postgres-9f4c991e6d41c45b.rlib --extern warpgate_protocol_ssh=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libwarpgate_protocol_ssh-934af5589d7bb082.rlib -Cforce-frame-pointers=yes --cfg tokio_unstable -L native=/build/source/target/aarch64-unknown-linux-gnu/release/build/aws-lc-sys-3511c01bdfb694ae/out -L native=/build/source/target/aarch64-unknown-linux-gnu/release/build/ring-49ffd716b6101122/out -L native=/build/source/target/aarch64-unknown-linux-gnu/release/build/libz-sys-c464cbaab0f964ad/out/lib -L native=/build/source/target/aarch64-unknown-linux-gnu/release/build/libz-sys-c464cbaab0f964ad/out/lib -L native=/build/source/target/aarch64-unknown-linux-gnu/release/build/libsqlite3-sys-edaafd0822b0c527/out -L native=/build/source/target/aarch64-unknown-linux-gnu/release/build/zstd-sys-30e5a3251368e01f/out` (exit status: 101)</pre>
