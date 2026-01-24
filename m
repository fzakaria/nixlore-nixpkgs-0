From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spade: 0.13.0 -> 0.16.0
Date: Sat, 24 Jan 2026 17:36:37 +0000
Message-ID: <483389.c3795212991@nixpkgs.nixlore.dev>
In-Reply-To: <483389@nixpkgs.nixlore.dev>
References: <483389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483389#issuecomment-3795212991
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 483389`
Commit: `e132b644f79180f46d9251c878e8da2a873c685c`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- spade
- swim

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- spade
- swim

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- spade

  :white_check_mark: 1 package built:

- swim

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- spade

  :white_check_mark: 1 package built:

- swim

---

Error logs: `x86_64-darwin`

spade
<pre>            &quot;_log_info&quot;, referenced from:
                extism_pdk::memory::Memory::log::h6fd4b2f20dd9cef0 in libextism_pdk-af29de55a81eb94b.rlib(extism_pdk-af29de55a81eb94b.extism_pdk.65c9a542b82ac6bf-cgu.0.rcgu.o)
            &quot;_log_trace&quot;, referenced from:
                extism_pdk::memory::Memory::log::h6fd4b2f20dd9cef0 in libextism_pdk-af29de55a81eb94b.rlib(extism_pdk-af29de55a81eb94b.extism_pdk.65c9a542b82ac6bf-cgu.0.rcgu.o)
            &quot;_log_warn&quot;, referenced from:
                extism_pdk::memory::Memory::log::h6fd4b2f20dd9cef0 in libextism_pdk-af29de55a81eb94b.rlib(extism_pdk-af29de55a81eb94b.extism_pdk.65c9a542b82ac6bf-cgu.0.rcgu.o)
            &quot;_output_set&quot;, referenced from:
                extism_pdk::memory::Memory::set_output::h2700877dff9aaf0e in libextism_pdk-af29de55a81eb94b.rlib(extism_pdk-af29de55a81eb94b.extism_pdk.65c9a542b82ac6bf-cgu.0.rcgu.o)
            &quot;_read_file&quot;, referenced from:
                spade_surfer_plugin::read_file::h48e665dc8826d8b1 in spade_surfer_plugin.spade_surfer_plugin.8db88577b19d3211-cgu.0.rcgu.o
            &quot;_store_u64&quot;, referenced from:
                extism_pdk::extism::store::h61da2832aa4a75b8 in libextism_pdk-af29de55a81eb94b.rlib(extism_pdk-af29de55a81eb94b.extism_pdk.65c9a542b82ac6bf-cgu.0.rcgu.o)
            &quot;_store_u8&quot;, referenced from:
                extism_pdk::extism::store::h61da2832aa4a75b8 in libextism_pdk-af29de55a81eb94b.rlib(extism_pdk-af29de55a81eb94b.extism_pdk.65c9a542b82ac6bf-cgu.0.rcgu.o)
          ld: symbol(s) not found for architecture x86_64
          clang: error: linker command failed with exit code 1 (use -v to see invocation)

error: could not compile `spade-surfer-plugin` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...</pre>

---

Error logs: `aarch64-darwin`

spade
<pre>            &quot;_log_info&quot;, referenced from:
                extism_pdk::memory::Memory::log::hcb5bcaf015e3f2f6 in libextism_pdk-2f5419b9a649db7f.rlib(extism_pdk-2f5419b9a649db7f.extism_pdk.ea0736394e911941-cgu.0.rcgu.o)
            &quot;_log_trace&quot;, referenced from:
                extism_pdk::memory::Memory::log::hcb5bcaf015e3f2f6 in libextism_pdk-2f5419b9a649db7f.rlib(extism_pdk-2f5419b9a649db7f.extism_pdk.ea0736394e911941-cgu.0.rcgu.o)
            &quot;_log_warn&quot;, referenced from:
                extism_pdk::memory::Memory::log::hcb5bcaf015e3f2f6 in libextism_pdk-2f5419b9a649db7f.rlib(extism_pdk-2f5419b9a649db7f.extism_pdk.ea0736394e911941-cgu.0.rcgu.o)
            &quot;_output_set&quot;, referenced from:
                extism_pdk::memory::Memory::set_output::hd84c647cdd5f88c6 in libextism_pdk-2f5419b9a649db7f.rlib(extism_pdk-2f5419b9a649db7f.extism_pdk.ea0736394e911941-cgu.0.rcgu.o)
            &quot;_read_file&quot;, referenced from:
                spade_surfer_plugin::read_file::h0e965aa7b92412c6 in spade_surfer_plugin.spade_surfer_plugin.cfc0996330878f8-cgu.0.rcgu.o
            &quot;_store_u64&quot;, referenced from:
                extism_pdk::extism::store::he815d933998ddcc0 in libextism_pdk-2f5419b9a649db7f.rlib(extism_pdk-2f5419b9a649db7f.extism_pdk.ea0736394e911941-cgu.0.rcgu.o)
            &quot;_store_u8&quot;, referenced from:
                extism_pdk::extism::store::he815d933998ddcc0 in libextism_pdk-2f5419b9a649db7f.rlib(extism_pdk-2f5419b9a649db7f.extism_pdk.ea0736394e911941-cgu.0.rcgu.o)
          ld: symbol(s) not found for architecture arm64
          clang: error: linker command failed with exit code 1 (use -v to see invocation)

error: could not compile `spade-surfer-plugin` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...</pre>
