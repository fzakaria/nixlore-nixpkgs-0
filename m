From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulsar-engine: init at 0.2.42
Date: Sat, 17 Jan 2026 20:29:50 +0000
Message-ID: <453332.c3764306267@nixpkgs.nixlore.dev>
In-Reply-To: <453332@nixpkgs.nixlore.dev>
References: <453332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453332#issuecomment-3764306267
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453332`
Commit: [`9ac2d1c6289a4f1c2a8d59df8bea6f56088fb0d8`](https://github.com/NixOS/nixpkgs/commit/9ac2d1c6289a4f1c2a8d59df8bea6f56088fb0d8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9ac2d1c6289a4f1c2a8d59df8bea6f56088fb0d8..pull/453332/head))
Merge: [`767d9c98bc0b10c0b7d8599e338cb232a0d7960c`](https://github.com/NixOS/nixpkgs/commit/767d9c98bc0b10c0b7d8599e338cb232a0d7960c)

Logs: https://github.com/Eveeifyeve/nixpkgs-review-gha/actions/runs/21100024777

---
### `x86_64-linux`

  :x: 1 package failed to build:

- pulsar-engine

---

Error logs: `x86_64-linux`

pulsar-engine
<pre>  --&gt; /build/pulsar-engine-0.1.88-vendor/gpui-0.2.1/src/platform/blade/dmabuf_export.rs:28:32
   |
28 |         let vk_image = texture.vk_image();
   |                                ^^^^^^^^ method not found in `blade_graphics::Texture`

error[E0599]: no method named `vk_texture_memory` found for reference `&amp;std::sync::Arc&lt;blade_graphics::Context&gt;` in the current scope
  --&gt; /build/pulsar-engine-0.1.88-vendor/gpui-0.2.1/src/platform/blade/dmabuf_export.rs:29:37
   |
29 |         let vk_memory = gpu_context.vk_texture_memory(texture)
   |                                     ^^^^^^^^^^^^^^^^^ method not found in `&amp;std::sync::Arc&lt;blade_graphics::Context&gt;`

error[E0599]: no method named `vk_external_memory_fd` found for reference `&amp;std::sync::Arc&lt;blade_graphics::Context&gt;` in the current scope
  --&gt; /build/pulsar-engine-0.1.88-vendor/gpui-0.2.1/src/platform/blade/dmabuf_export.rs:32:41
   |
32 |         let ext_memory_fd = gpu_context.vk_external_memory_fd()
   |                                         ^^^^^^^^^^^^^^^^^^^^^ method not found in `&amp;std::sync::Arc&lt;blade_graphics::Context&gt;`

For more information about this error, try `rustc --explain E0599`.
error: could not compile `gpui` (lib) due to 4 previous errors
warning: build failed, waiting for other jobs to finish...</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- pulsar-engine

---

Error logs: `aarch64-linux`

pulsar-engine
<pre>  --&gt; /build/pulsar-engine-0.1.88-vendor/gpui-0.2.1/src/platform/blade/dmabuf_export.rs:28:32
   |
28 |         let vk_image = texture.vk_image();
   |                                ^^^^^^^^ method not found in `blade_graphics::Texture`

error[E0599]: no method named `vk_texture_memory` found for reference `&amp;std::sync::Arc&lt;blade_graphics::Context&gt;` in the current scope
  --&gt; /build/pulsar-engine-0.1.88-vendor/gpui-0.2.1/src/platform/blade/dmabuf_export.rs:29:37
   |
29 |         let vk_memory = gpu_context.vk_texture_memory(texture)
   |                                     ^^^^^^^^^^^^^^^^^ method not found in `&amp;std::sync::Arc&lt;blade_graphics::Context&gt;`

error[E0599]: no method named `vk_external_memory_fd` found for reference `&amp;std::sync::Arc&lt;blade_graphics::Context&gt;` in the current scope
  --&gt; /build/pulsar-engine-0.1.88-vendor/gpui-0.2.1/src/platform/blade/dmabuf_export.rs:32:41
   |
32 |         let ext_memory_fd = gpu_context.vk_external_memory_fd()
   |                                         ^^^^^^^^^^^^^^^^^^^^^ method not found in `&amp;std::sync::Arc&lt;blade_graphics::Context&gt;`

For more information about this error, try `rustc --explain E0599`.
error: could not compile `gpui` (lib) due to 4 previous errors
warning: build failed, waiting for other jobs to finish...</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- pulsar-engine

---

Error logs: `x86_64-darwin`

pulsar-engine
<pre>   Compiling rust-embed-impl v6.8.1
   Compiling perf v0.1.0 (https://github.com/tristanpoland/zed?rev=2047043a00dc138e3d8127c8921c96927acea8f8#2047043a)
error: failed to run custom build command for `media v0.1.0 (https://github.com/tristanpoland/zed?rev=2047043a00dc138e3d8127c8921c96927acea8f8#2047043a)`

Caused by:
  process didn&#x27;t exit successfully: `/nix/build/nix-30874-1837240333/source/target/release/build/media-d5a79bc86a90f1e4/build-script-build` (exit status: 101)
  --- stdout
  cargo:rerun-if-changed=src/bindings.h
  cargo:rerun-if-env-changed=TARGET
  cargo:rerun-if-env-changed=BINDGEN_EXTRA_CLANG_ARGS_x86_64-apple-darwin
  cargo:rerun-if-env-changed=BINDGEN_EXTRA_CLANG_ARGS_x86_64_apple_darwin
  cargo:rerun-if-env-changed=BINDGEN_EXTRA_CLANG_ARGS
  cargo:rerun-if-changed=src/bindings.h

  --- stderr

  thread &#x27;main&#x27; (276864) panicked at /nix/build/nix-30874-1837240333/pulsar-engine-0.1.88-vendor/bindgen-0.71.1/lib.rs:604:27:
  Unable to find libclang: &quot;couldn&#x27;t find any valid shared libraries matching: [&#x27;libclang.dylib&#x27;], set the `LIBCLANG_PATH` environment variable to a path where one of these files can be found (invalid: [])&quot;
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- pulsar-engine

---

Error logs: `aarch64-darwin`

pulsar-engine
<pre>   Compiling rust-embed-impl v6.8.1
   Compiling perf v0.1.0 (https://github.com/tristanpoland/zed?rev=2047043a00dc138e3d8127c8921c96927acea8f8#2047043a)
error: failed to run custom build command for `media v0.1.0 (https://github.com/tristanpoland/zed?rev=2047043a00dc138e3d8127c8921c96927acea8f8#2047043a)`

Caused by:
  process didn&#x27;t exit successfully: `/nix/build/nix-24249-3411771560/source/target/release/build/media-7bb0dffe3dacd928/build-script-build` (exit status: 101)
  --- stdout
  cargo:rerun-if-changed=src/bindings.h
  cargo:rerun-if-env-changed=TARGET
  cargo:rerun-if-env-changed=BINDGEN_EXTRA_CLANG_ARGS_aarch64-apple-darwin
  cargo:rerun-if-env-changed=BINDGEN_EXTRA_CLANG_ARGS_aarch64_apple_darwin
  cargo:rerun-if-env-changed=BINDGEN_EXTRA_CLANG_ARGS
  cargo:rerun-if-changed=src/bindings.h

  --- stderr

  thread &#x27;main&#x27; (205650) panicked at /nix/build/nix-24249-3411771560/pulsar-engine-0.1.88-vendor/bindgen-0.71.1/lib.rs:604:27:
  Unable to find libclang: &quot;couldn&#x27;t find any valid shared libraries matching: [&#x27;libclang.dylib&#x27;], set the `LIBCLANG_PATH` environment variable to a path where one of these files can be found (invalid: [])&quot;
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>
