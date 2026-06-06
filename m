From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] murmure: init at 1.9.0
Date: Sat, 06 Jun 2026 10:37:53 +0000
Message-ID: <455882.c4638269038@nixpkgs.nixlore.dev>
In-Reply-To: <455882@nixpkgs.nixlore.dev>
References: <455882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455882#issuecomment-4638269038
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 455882`
Commit: [`e621b9b876a9c87083d67f3f95b94e4af49c93b7`](https://github.com/NixOS/nixpkgs/commit/e621b9b876a9c87083d67f3f95b94e4af49c93b7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e621b9b876a9c87083d67f3f95b94e4af49c93b7..pull/455882/head))
Merge: [`a17ebec6cf51e962db449a5b166f956c34316cb4`](https://github.com/NixOS/nixpkgs/commit/a17ebec6cf51e962db449a5b166f956c34316cb4)

Logs: https://github.com/drupol/nixpkgs-review-gha/actions/runs/27059648356

---
### `x86_64-linux`

  :x: 1 package failed to build:

- murmure

---

murmure
<pre>   Compiling text2num v2.6.5
   Compiling rcgen v0.13.2
   Compiling keyring v3.6.3
   Compiling axum-server v0.7.3
   Compiling input-linux v0.7.1
   Compiling local-ip-address v0.6.11
   Compiling unicode-normalization v0.1.25
   Compiling enigo v0.6.1
   Compiling tauri-plugin-single-instance v2.3.6
   Compiling qrcode v0.14.1
   Compiling hostname v0.4.2
   Compiling libloading v0.8.9
   Compiling hound v3.5.1
    Finished `release` profile [optimized] target(s) in 15m 14s
       Built application at: /build/source/target/x86_64-unknown-linux-gnu/release/murmure

thread &#x27;main&#x27; (1821) panicked at crates/tauri-cli/src/interface/rust.rs:1705:17:
Can&#x27;t detect any appindicator library
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
/nix/store/yd06s7lhw2045qrfawv74lchsf6pss5j-tauri-hook/nix-support/setup-hook: line 7:  1821 Aborted                    (core dumped) env &quot;CC_X86_64_UNKNOWN_LINUX_GNU=/nix/store/788mx070y81zjlg5ipcl0cra3afviw9k-gcc-wrapper-15.2.0/bin/cc&quot; &quot;CXX_X86_64_UNKNOWN_LINUX_GNU=/nix/store/788mx070y81zjlg5ipcl0cra3afviw9k-gcc-wrapper-15.2.0/bin/c++&quot; &quot;CARGO_TARGET_X86_64_UNKNOWN_LINUX_GNU_LINKER=/nix/store/788mx070y81zjlg5ipcl0cra3afviw9k-gcc-wrapper-15.2.0/bin/cc&quot; &quot;CARGO_BUILD_TARGET=x86_64-unknown-linux-gnu&quot; &quot;HOST_CC=/nix/store/788mx070y81zjlg5ipcl0cra3afviw9k-gcc-wrapper-15.2.0/bin/cc&quot; &quot;HOST_CXX=/nix/store/788mx070y81zjlg5ipcl0cra3afviw9k-gcc-wrapper-15.2.0/bin/c++&quot; &quot;CC_X86_64_UNKNOWN_LINUX_GNU=/nix/store/788mx070y81zjlg5ipcl0cra3afviw9k-gcc-wrapper-15.2.0/bin/cc&quot; &quot;CXX_X86_64_UNKNOWN_LINUX_GNU=/nix/store/788mx070y81zjlg5ipcl0cra3afviw9k-gcc-wrapper-15.2.0/bin/c++&quot; &quot;CARGO_TARGET_X86_64_UNKNOWN_LINUX_GNU_LINKER=/nix/store/788mx070y81zjlg5ipcl0cra3afviw9k-gcc-wrapper-15.2.0/bin/cc&quot; cargo tauri build &quot;${tauriFlagsArray[@]}&quot; -- &quot;${cargoFlagsArray[@]}&quot;</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- murmure

---

murmure
<pre>   Compiling rodio v0.22.2
   Compiling rcgen v0.13.2
   Compiling keyring v3.6.3
   Compiling axum-server v0.7.3
   Compiling local-ip-address v0.6.11
   Compiling input-linux v0.7.1
   Compiling unicode-normalization v0.1.25
   Compiling enigo v0.6.1
   Compiling tauri-plugin-single-instance v2.3.6
   Compiling qrcode v0.14.1
   Compiling hostname v0.4.2
   Compiling libloading v0.8.9
   Compiling hound v3.5.1
    Finished `release` profile [optimized] target(s) in 12m 40s
       Built application at: /build/source/target/aarch64-unknown-linux-gnu/release/murmure

thread &#x27;main&#x27; (1821) panicked at crates/tauri-cli/src/interface/rust.rs:1705:17:
Can&#x27;t detect any appindicator library
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
/nix/store/hrqsjx89vy98yrpcgjl4cwngzzkrd9zn-tauri-hook/nix-support/setup-hook: line 7:  1821 Aborted                    (core dumped) env &quot;CC_AARCH64_UNKNOWN_LINUX_GNU=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/cc&quot; &quot;CXX_AARCH64_UNKNOWN_LINUX_GNU=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/c++&quot; &quot;CARGO_TARGET_AARCH64_UNKNOWN_LINUX_GNU_LINKER=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/cc&quot; &quot;CARGO_BUILD_TARGET=aarch64-unknown-linux-gnu&quot; &quot;HOST_CC=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/cc&quot; &quot;HOST_CXX=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/c++&quot; &quot;CC_AARCH64_UNKNOWN_LINUX_GNU=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/cc&quot; &quot;CXX_AARCH64_UNKNOWN_LINUX_GNU=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/c++&quot; &quot;CARGO_TARGET_AARCH64_UNKNOWN_LINUX_GNU_LINKER=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/cc&quot; cargo tauri build &quot;${tauriFlagsArray[@]}&quot; -- &quot;${cargoFlagsArray[@]}&quot;</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- murmure

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- murmure
