From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 8983 -> 9080
Date: Thu, 07 May 2026 22:38:21 +0000
Message-ID: <515820.c4401676346@nixpkgs.nixlore.dev>
In-Reply-To: <515820@nixpkgs.nixlore.dev>
References: <515820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515820#issuecomment-4401676346
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 515820`
Commit: [`4df7ad0691576511ea3b2882521eeee9012cfa30`](https://github.com/NixOS/nixpkgs/commit/4df7ad0691576511ea3b2882521eeee9012cfa30) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4df7ad0691576511ea3b2882521eeee9012cfa30..pull/515820/head))
Merge: [`886f952b0866160f219ad4ccc3f22718cab44bb3`](https://github.com/NixOS/nixpkgs/commit/886f952b0866160f219ad4ccc3f22718cab44bb3)

Logs: https://github.com/yuannan/nixpkgs-review-gha/actions/runs/25521894414

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- llama-cpp-vulkan
- llama-cpp-vulkan.dev
- ramalama
- ramalama.dist
- tabby

  :white_check_mark: 4 packages built:

- llama-cpp
- llama-cpp-rocm
- llama-cpp-rocm.dev
- llama-cpp.dev

---

Error logs: `x86_64-linux`

llama-cpp-vulkan
<pre>/nix/store/p2vkw5s89ff1fs2d2rxqxiqil9s0jpcm-binutils-2.46/bin/ld.bfd: bin/libggml-vulkan.so.0.11.0: undefined reference to `matmul_id_subgroup_nvfp4_f32_aligned_f16acc_cm1_len&#x27;
/nix/store/p2vkw5s89ff1fs2d2rxqxiqil9s0jpcm-binutils-2.46/bin/ld.bfd: bin/libggml-vulkan.so.0.11.0: undefined reference to `matmul_id_subgroup_iq4_nl_f32_aligned_f16acc_cm1_len&#x27;
/nix/store/p2vkw5s89ff1fs2d2rxqxiqil9s0jpcm-binutils-2.46/bin/ld.bfd: bin/libggml-vulkan.so.0.11.0: undefined reference to `matmul_id_subgroup_iq4_xs_f32_f16acc_cm1_len&#x27;
/nix/store/p2vkw5s89ff1fs2d2rxqxiqil9s0jpcm-binutils-2.46/bin/ld.bfd: bin/libggml-vulkan.so.0.11.0: undefined reference to `matmul_id_subgroup_iq4_nl_f32_aligned_f16acc_cm1_data&#x27;
/nix/store/p2vkw5s89ff1fs2d2rxqxiqil9s0jpcm-binutils-2.46/bin/ld.bfd: bin/libggml-vulkan.so.0.11.0: undefined reference to `matmul_id_subgroup_nvfp4_f32_f16acc_cm1_len&#x27;
/nix/store/p2vkw5s89ff1fs2d2rxqxiqil9s0jpcm-binutils-2.46/bin/ld.bfd: bin/libggml-vulkan.so.0.11.0: undefined reference to `matmul_id_subgroup_iq3_s_f32_aligned_f16acc_cm1_data&#x27;
/nix/store/p2vkw5s89ff1fs2d2rxqxiqil9s0jpcm-binutils-2.46/bin/ld.bfd: bin/libggml-vulkan.so.0.11.0: undefined reference to `matmul_id_subgroup_iq3_s_f32_f16acc_cm1_len&#x27;
/nix/store/p2vkw5s89ff1fs2d2rxqxiqil9s0jpcm-binutils-2.46/bin/ld.bfd: bin/libggml-vulkan.so.0.11.0: undefined reference to `matmul_id_subgroup_mxfp4_f32_f16acc_cm1_data&#x27;
/nix/store/p2vkw5s89ff1fs2d2rxqxiqil9s0jpcm-binutils-2.46/bin/ld.bfd: bin/libggml-vulkan.so.0.11.0: undefined reference to `matmul_id_subgroup_iq4_xs_f32_aligned_f16acc_cm1_len&#x27;
/nix/store/p2vkw5s89ff1fs2d2rxqxiqil9s0jpcm-binutils-2.46/bin/ld.bfd: bin/libggml-vulkan.so.0.11.0: undefined reference to `matmul_id_subgroup_iq4_xs_f32_f16acc_cm1_data&#x27;
/nix/store/p2vkw5s89ff1fs2d2rxqxiqil9s0jpcm-binutils-2.46/bin/ld.bfd: bin/libggml-vulkan.so.0.11.0: undefined reference to `matmul_id_subgroup_mxfp4_f32_aligned_f16acc_cm1_data&#x27;
/nix/store/p2vkw5s89ff1fs2d2rxqxiqil9s0jpcm-binutils-2.46/bin/ld.bfd: bin/libggml-vulkan.so.0.11.0: undefined reference to `matmul_id_subgroup_mxfp4_f32_aligned_f16acc_cm1_len&#x27;
/nix/store/p2vkw5s89ff1fs2d2rxqxiqil9s0jpcm-binutils-2.46/bin/ld.bfd: bin/libggml-vulkan.so.0.11.0: undefined reference to `matmul_id_subgroup_iq4_nl_f32_f16acc_cm1_len&#x27;
/nix/store/p2vkw5s89ff1fs2d2rxqxiqil9s0jpcm-binutils-2.46/bin/ld.bfd: bin/libggml-vulkan.so.0.11.0: undefined reference to `matmul_id_subgroup_iq4_xs_f32_aligned_f16acc_cm1_data&#x27;
/nix/store/p2vkw5s89ff1fs2d2rxqxiqil9s0jpcm-binutils-2.46/bin/ld.bfd: bin/libggml-vulkan.so.0.11.0: undefined reference to `matmul_id_subgroup_mxfp4_f32_f16acc_cm1_len&#x27;
collect2: error: ld returned 1 exit status
[619/640] Building CXX object tools/export-lora/CMakeFiles/llama-export-lora.dir/export-lora.cpp.o
[620/640] Building CXX object tools/fit-params/CMakeFiles/llama-fit-params.dir/fit-params.cpp.o
[621/640] Building CXX object tools/results/CMakeFiles/llama-results.dir/results.cpp.o
ninja: build stopped: subcommand failed.</pre>

tabby
<pre>...
77 | /         LOCAL_RECORDER.with(|local_recorder| {
78 | |             local_recorder.set(Some(recorder_ptr));
79 | |         });
   | |          ^
   | |          |
   | |__________`recorder` escapes the associated function body here
   |            argument requires that `&#x27;1` must outlive `&#x27;static`
   |
note: raw pointer casts of trait objects cannot extend lifetimes
  --&gt; /build/tabby-0.28.0-vendor/source-registry-0/metrics-0.22.3/src/recorder/mod.rs:75:60
   |
75 |         let recorder_ptr = unsafe { NonNull::new_unchecked(recorder as *const _ as *mut _) };
   |                                                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
   = note: this was previously accepted by the compiler but was changed recently
   = help: see &lt;https://github.com/rust-lang/rust/issues/141402&gt; for more information

For more information about this error, try `rustc --explain E0521`.
error: could not compile `metrics` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tabby

  :white_check_mark: 6 packages built:

- llama-cpp
- llama-cpp-vulkan
- llama-cpp-vulkan.dev
- llama-cpp.dev
- ramalama
- ramalama.dist

---

Error logs: `aarch64-linux`

tabby
<pre>...
77 | /         LOCAL_RECORDER.with(|local_recorder| {
78 | |             local_recorder.set(Some(recorder_ptr));
79 | |         });
   | |          ^
   | |          |
   | |__________`recorder` escapes the associated function body here
   |            argument requires that `&#x27;1` must outlive `&#x27;static`
   |
note: raw pointer casts of trait objects cannot extend lifetimes
  --&gt; /build/tabby-0.28.0-vendor/source-registry-0/metrics-0.22.3/src/recorder/mod.rs:75:60
   |
75 |         let recorder_ptr = unsafe { NonNull::new_unchecked(recorder as *const _ as *mut _) };
   |                                                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
   = note: this was previously accepted by the compiler but was changed recently
   = help: see &lt;https://github.com/rust-lang/rust/issues/141402&gt; for more information

For more information about this error, try `rustc --explain E0521`.
error: could not compile `metrics` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- llama-cpp
- llama-cpp-vulkan
- llama-cpp-vulkan.dev
- llama-cpp.dev

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- tabby

  :white_check_mark: 6 packages built:

- llama-cpp
- llama-cpp-vulkan
- llama-cpp-vulkan.dev
- llama-cpp.dev
- ramalama
- ramalama.dist

---

Error logs: `aarch64-darwin`

tabby
<pre>...
77 | /         LOCAL_RECORDER.with(|local_recorder| {
78 | |             local_recorder.set(Some(recorder_ptr));
79 | |         });
   | |          ^
   | |          |
   | |__________`recorder` escapes the associated function body here
   |            argument requires that `&#x27;1` must outlive `&#x27;static`
   |
note: raw pointer casts of trait objects cannot extend lifetimes
  --&gt; /nix/build/nix-4399-2540457915/tabby-0.28.0-vendor/source-registry-0/metrics-0.22.3/src/recorder/mod.rs:75:60
   |
75 |         let recorder_ptr = unsafe { NonNull::new_unchecked(recorder as *const _ as *mut _) };
   |                                                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
   = note: this was previously accepted by the compiler but was changed recently
   = help: see &lt;https://github.com/rust-lang/rust/issues/141402&gt; for more information

For more information about this error, try `rustc --explain E0521`.
error: could not compile `metrics` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...</pre>
