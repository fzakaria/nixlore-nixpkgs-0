From: "r4v3n6101" <r4v3n6101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yggdrasil-ng: init at 0.1.4
Date: Mon, 13 Apr 2026 09:47:17 +0000
Message-ID: <509493.c4235439004@nixpkgs.nixlore.dev>
In-Reply-To: <509493@nixpkgs.nixlore.dev>
References: <509493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509493#issuecomment-4235439004
X-GitHub-Login: r4v3n6101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 509493`
Commit: `4c33a30e6aa2dd89f769473bb23409ae07d896c4`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- yggdrasil-ng

---
### `aarch64-linux`

  :x: 1 package failed to build:

- yggdrasil-ng

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- yggdrasil-ng

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- yggdrasil-ng

---

Error logs: `aarch64-linux`

yggdrasil-ng
<pre>   Compiling blocking v1.6.2
   Compiling tokio-util v0.7.18
   Compiling pem v3.0.6
   Compiling idna v1.1.0
   Compiling sha2 v0.11.0
   Compiling rand v0.8.5
   Compiling crypto_box v0.9.1
   Compiling ed25519-dalek v2.2.0
   Compiling matchers v0.2.0
   Compiling yasna v0.5.2
   Compiling tracing-log v0.2.0
   Compiling toml_datetime v1.0.1+spec-1.1.0
   Compiling serde_spanned v1.0.4
   Compiling async-trait v0.1.89
   Compiling serde_derive v1.0.228
error: could not compile `netlink-packet-route` (lib)

Caused by:
  process didn&#x27;t exit successfully: `rustc --crate-name netlink_packet_route --edition=2021 /nix/var/nix/builds/nix-1501-869990361/yggdrasil-ng-0.1.4-vendor/source-registry-0/netlink-packet-route-0.24.0/src/lib.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts,future-incompat --crate-type lib --emit=dep-info,metadata,link -C opt-level=2 -C codegen-units=1 --check-cfg &#x27;cfg(docsrs,test)&#x27; --check-cfg &#x27;cfg(feature, values(&quot;rich_nlas&quot;))&#x27; -C metadata=496e4a32bd240356 -C extra-filename=-65e66dd3b6d88fec --out-dir /nix/var/nix/builds/nix-1501-869990361/source/target/aarch64-unknown-linux-gnu/release/deps --target aarch64-unknown-linux-gnu -C linker=/nix/store/waack2w5n0208w1qy7pxnwxbsq2n26vm-gcc-wrapper-15.2.0/bin/cc -L dependency=/nix/var/nix/builds/nix-1501-869990361/source/target/aarch64-unknown-linux-gnu/release/deps -L dependency=/nix/var/nix/builds/nix-1501-869990361/source/target/release/deps --extern anyhow=/nix/var/nix/builds/nix-1501-869990361/source/target/aarch64-unknown-linux-gnu/release/deps/libanyhow-d4594f514a47da29.rmeta --extern bitflags=/nix/var/nix/builds/nix-1501-869990361/source/target/aarch64-unknown-linux-gnu/release/deps/libbitflags-211edd7f4ed343dd.rmeta --extern byteorder=/nix/var/nix/builds/nix-1501-869990361/source/target/aarch64-unknown-linux-gnu/release/deps/libbyteorder-00502cc447a69f83.rmeta --extern libc=/nix/var/nix/builds/nix-1501-869990361/source/target/aarch64-unknown-linux-gnu/release/deps/liblibc-8e713dd26c5d6bf8.rmeta --extern log=/nix/var/nix/builds/nix-1501-869990361/source/target/aarch64-unknown-linux-gnu/release/deps/liblog-e34a7ce368cd5f70.rmeta --extern netlink_packet_core=/nix/var/nix/builds/nix-1501-869990361/source/target/aarch64-unknown-linux-gnu/release/deps/libnetlink_packet_core-8b61f17aa00cc549.rmeta --extern netlink_packet_utils=/nix/var/nix/builds/nix-1501-869990361/source/target/aarch64-unknown-linux-gnu/release/deps/libnetlink_packet_utils-a74806e24335b058.rmeta --cap-lints allow -Cforce-frame-pointers=yes` (signal: 9, SIGKILL: kill)
warning: build failed, waiting for other jobs to finish...</pre>
