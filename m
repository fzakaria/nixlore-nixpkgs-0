From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tt-flash: cleanup
Date: Sun, 07 Jun 2026 04:33:51 +0000
Message-ID: <517344.c4641423321@nixpkgs.nixlore.dev>
In-Reply-To: <517344@nixpkgs.nixlore.dev>
References: <517344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517344#issuecomment-4641423321
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 517344`
Commit: `75ca23c8314fd98d2e048a9a979343084f0cab0b`

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python314Packages.pyluwen
- python314Packages.tt-flash

  :white_check_mark: 6 packages built:

- python313Packages.pyluwen
- python313Packages.tt-flash
- tt-burnin
- tt-smi
- tt-system-tools
- tt-topology

---

python314Packages.pyluwen
<pre>   Compiling prost v0.13.5
   Compiling prost-types v0.13.5
   Compiling prost-build v0.13.5
   Compiling bincode v1.3.3
   Compiling luwen-api v0.8.5 (/build/source/crates/luwen-api)
   Compiling luwen-pci v0.8.5 (/build/source/crates/luwen-pci)
   Compiling luwen v0.8.5 (/build/source)
   Compiling pyluwen v0.8.5 (/build/source/bind/pyluwen)
error: linking with `/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/cc` failed: exit status: 1
  |
  = note:  &quot;/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/cc&quot; &quot;-Wl,--version-script=/build/source/target/aarch64-unknown-linux-gnu/release/deps/rustcwnzJyf/list&quot; &quot;-Wl,--no-undefined-version&quot; &quot;/build/source/target/aarch64-unknown-linux-gnu/release/deps/rustcwnzJyf/symbols.o&quot; &quot;&lt;17 object files omitted&gt;&quot; &quot;-Wl,--as-needed&quot; &quot;-Wl,-Bstatic&quot; &quot;/build/source/target/aarch64-unknown-linux-gnu/release/deps/{libpyo3-7b0f433a95d1db25,libmemoffset-fd00e3ec786f681e,libparking_lot-34b2faf26bbfbf46,libparking_lot_core-b3362fafd9210854,libsmallvec-5e250cc0d588acbc,liblock_api-2ae48ec09cc2475c,libscopeguard-e942f6bb9f4e6d71,libpyo3_ffi-66c3e324d1e63391,libinventory-ace1dad5a2eace38,libunindent-d3835b5996bdb4bf,libluwen-0d3f2c7f82b327b4,libluwen_pci-77d0951232bd7801,libindicatif-3f77555897a7286c,libportable_atomic-76bfc400c494edf6,libnumber_prefix-e581c3211becd910,libconsole-30ba302c0a50546c,libunicode_width-7609f5b99573fda8,libluwen_kmd-332ae63080a7b82d,libmemmap2-f90b7f1e5f6558ea,libtracing-99dfd150eae3811a,libpin_project_lite-9413e82e480931e0,libtracing_core-623efd1f763000ea,libnix-5593626fe0cf8342,libmemoffset-1abe94b270776259,libpin_utils-ac934fdb8a2ac761,libbitflags-c8a8d8d8be85e371,liblibc-758e66694f7f3cf0,libluwen_api-2c2203a452f345a5,libbincode-a5afa69cc89679d1,libonce_cell-f693b8c69147a4d4,librust_embed-00206a6e8c44f622,librust_embed_utils-df35c52a305e8cd8,libwalkdir-a1df077f15aa9768,libsame_file-b88fc45df456e8ca,libsha2-b8d598a848c38a11,libcfg_if-528330b204fbec8d,libdigest-9f07639c41a2906a,libblock_buffer-c8320f0c3298e652,libcrypto_common-29f70638bdb7bbd3,libgeneric_array-8b1abe3e971f84f7,libtypenum-aade7f80620542d9,libprost-ee8cfecdf423ae6d,libbytes-af3061f33652c1d5,libserde_json-54f2d8c0e1bfe31a,libmemchr-a29f52fd8b421aeb,libitoa-ef08783ccf66a551,libryu-36b879a3d7d262b0,libserde-dcb857b2cd978cef,libserde_core-6fd15b0e251c6251,libnum_traits-56c304b5b82f935c,libbytemuck-12735a5ec93272c2,libthiserror-5e2bdd6aff8c17ab,libluwen_def-ff8b4448c1d3e94b}.rlib&quot; &quot;&lt;sysroot&gt;/lib/rustlib/aarch64-unknown-linux-gnu/lib/{libstd-*,libpanic_unwind-*,libobject-*,libmemchr-*,libaddr2line-*,libgimli-*,libcfg_if-*,librustc_demangle-*,libstd_detect-*,libhashbrown-*,librustc_std_workspace_alloc-*,libminiz_oxide-*,libadler2-*,libunwind-*,liblibc-*,librustc_std_workspace_core-*,liballoc-*,libcore-*,libcompiler_builtins-*}.rlib&quot; &quot;-Wl,-Bdynamic&quot; &quot;-lgcc_s&quot; &quot;-lutil&quot; &quot;-lrt&quot; &quot;-lpthread&quot; &quot;-lm&quot; &quot;-ldl&quot; &quot;-lc&quot; &quot;-L&quot; &quot;/build/source/target/aarch64-unknown-linux-gnu/release/deps/rustcwnzJyf/raw-dylibs&quot; &quot;-Wl,--eh-frame-hdr&quot; &quot;-Wl,-z,noexecstack&quot; &quot;-L&quot; &quot;&lt;sysroot&gt;/lib/rustlib/aarch64-unknown-linux-gnu/lib&quot; &quot;-o&quot; &quot;/build/source/target/aarch64-unknown-linux-gnu/release/deps/libpyluwen.so&quot; &quot;-Wl,--gc-sections&quot; &quot;-shared&quot; &quot;-Wl,-z,relro,-z,now&quot; &quot;-Wl,-O1&quot; &quot;-Wl,--strip-all&quot; &quot;-nodefaultlibs&quot;
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: /build/source/target/aarch64-unknown-linux-gnu/release/deps/pyluwen.pyluwen.f039194732d2f813-cgu.06.rcgu.o: file not recognized: file format not recognized
          collect2: error: ld returned 1 exit status

error: could not compile `pyluwen` (lib) due to 1 previous error
💥 maturin failed
  Caused by: Failed to build a native library through cargo
  Caused by: Cargo build finished with &quot;exit status: 101&quot;: `env -u CARGO PYO3_BUILD_EXTENSION_MODULE=&quot;1&quot; PYO3_ENVIRONMENT_SIGNATURE=&quot;cpython-3.14-64bit&quot; PYO3_PYTHON=&quot;/nix/store/rl4kma7jrdrmy725x7369n7wlmdy9is6-python3-3.14.4/bin/python3.14&quot; PYTHON_SYS_EXECUTABLE=&quot;/nix/store/rl4kma7jrdrmy725x7369n7wlmdy9is6-python3-3.14.4/bin/python3.14&quot; &quot;cargo&quot; &quot;rustc&quot; &quot;--jobs&quot; &quot;128&quot; &quot;--profile&quot; &quot;release&quot; &quot;--features&quot; &quot;pyo3/extension-module&quot; &quot;--target&quot; &quot;aarch64-unknown-linux-gnu&quot; &quot;--message-format&quot; &quot;json-render-diagnostics&quot; &quot;--offline&quot; &quot;--manifest-path&quot; &quot;/build/source/bind/pyluwen/Cargo.toml&quot; &quot;--lib&quot; &quot;--&quot; &quot;-C&quot; &quot;strip=symbols&quot;`</pre>
