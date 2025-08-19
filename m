From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinymist: 0.13.22 -> 0.13.27
Date: Tue, 19 Aug 2025 17:41:07 +0000
Message-ID: <435051.c3201627782@nixpkgs.nixlore.dev>
In-Reply-To: <435051@nixpkgs.nixlore.dev>
References: <435051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435051#issuecomment-3201627782
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 435051`

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/17077074659

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- tinymist
- vscode-extensions.myriad-dreamin.tinymist

---

Error logs: `x86_64-linux`

tinymist
<pre>   Compiling http v1.3.1
   Compiling syn v1.0.109
   Compiling typenum v1.18.0
   Compiling wasm-bindgen-backend v0.2.100
   Compiling terminal_size v0.4.2
   Compiling hayro-font v0.1.0 (https://github.com/LaurenzV/hayro?rev=e701f95#e701f956)
   Compiling generic-array v0.14.7
   Compiling strsim v0.11.1
   Compiling clap_lex v0.7.5
   Compiling httparse v1.10.1
   Compiling clap_builder v4.5.43
   Compiling hayro-interpret v0.1.0 (https://github.com/LaurenzV/hayro?rev=e701f95#e701f956)
error: couldn't read `/build/tinymist-0.13.27-vendor/hayro-interpret-0.1.0/src/../../assets/CGATS001Compat-v2-micro.icc`: No such file or directory (os error 2)
   --> /build/tinymist-0.13.27-vendor/hayro-interpret-0.1.0/src/color.rs:837:9
    |
837 |         include_bytes!("../../assets/CGATS001Compat-v2-micro.icc"),
    |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

error: could not compile `hayro-interpret` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- tinymist
- vscode-extensions.myriad-dreamin.tinymist

---

Error logs: `aarch64-linux`

tinymist
<pre>   Compiling http v1.3.1
   Compiling syn v1.0.109
   Compiling typenum v1.18.0
   Compiling wasm-bindgen-backend v0.2.100
   Compiling terminal_size v0.4.2
   Compiling hayro-font v0.1.0 (https://github.com/LaurenzV/hayro?rev=e701f95#e701f956)
   Compiling generic-array v0.14.7
   Compiling clap_lex v0.7.5
   Compiling strsim v0.11.1
   Compiling httparse v1.10.1
   Compiling clap_builder v4.5.43
   Compiling hayro-interpret v0.1.0 (https://github.com/LaurenzV/hayro?rev=e701f95#e701f956)
error: couldn't read `/build/tinymist-0.13.27-vendor/hayro-interpret-0.1.0/src/../../assets/CGATS001Compat-v2-micro.icc`: No such file or directory (os error 2)
   --> /build/tinymist-0.13.27-vendor/hayro-interpret-0.1.0/src/color.rs:837:9
    |
837 |         include_bytes!("../../assets/CGATS001Compat-v2-micro.icc"),
    |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

error: could not compile `hayro-interpret` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- tinymist
- vscode-extensions.myriad-dreamin.tinymist

---

Error logs: `x86_64-darwin`

tinymist
<pre>   Compiling http v1.3.1
   Compiling syn v1.0.109
   Compiling typenum v1.18.0
   Compiling wasm-bindgen-backend v0.2.100
   Compiling terminal_size v0.4.2
   Compiling hayro-font v0.1.0 (https://github.com/LaurenzV/hayro?rev=e701f95#e701f956)
   Compiling generic-array v0.14.7
   Compiling clap_lex v0.7.5
   Compiling httparse v1.10.1
   Compiling strsim v0.11.1
   Compiling clap_builder v4.5.43
   Compiling hayro-interpret v0.1.0 (https://github.com/LaurenzV/hayro?rev=e701f95#e701f956)
error: couldn't read `/nix/build/nix-build-tinymist-0.13.27.drv-2830-4282023593/tinymist-0.13.27-vendor/hayro-interpret-0.1.0/src/../../assets/CGATS001Compat-v2-micro.icc`: No such file or directory (os error 2)
   --> /nix/build/nix-build-tinymist-0.13.27.drv-2830-4282023593/tinymist-0.13.27-vendor/hayro-interpret-0.1.0/src/color.rs:837:9
    |
837 |         include_bytes!("../../assets/CGATS001Compat-v2-micro.icc"),
    |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

error: could not compile `hayro-interpret` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- tinymist
- vscode-extensions.myriad-dreamin.tinymist

---

Error logs: `aarch64-darwin`

tinymist
<pre>   Compiling http v1.3.1
   Compiling syn v1.0.109
   Compiling typenum v1.18.0
   Compiling wasm-bindgen-backend v0.2.100
   Compiling terminal_size v0.4.2
   Compiling hayro-font v0.1.0 (https://github.com/LaurenzV/hayro?rev=e701f95#e701f956)
   Compiling generic-array v0.14.7
   Compiling clap_lex v0.7.5
   Compiling strsim v0.11.1
   Compiling httparse v1.10.1
   Compiling clap_builder v4.5.43
   Compiling hayro-interpret v0.1.0 (https://github.com/LaurenzV/hayro?rev=e701f95#e701f956)
error: couldn't read `/nix/build/nix-build-tinymist-0.13.27.drv-3166-3600287825/tinymist-0.13.27-vendor/hayro-interpret-0.1.0/src/../../assets/CGATS001Compat-v2-micro.icc`: No such file or directory (os error 2)
   --> /nix/build/nix-build-tinymist-0.13.27.drv-3166-3600287825/tinymist-0.13.27-vendor/hayro-interpret-0.1.0/src/color.rs:837:9
    |
837 |         include_bytes!("../../assets/CGATS001Compat-v2-micro.icc"),
    |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

error: could not compile `hayro-interpret` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...</pre>
