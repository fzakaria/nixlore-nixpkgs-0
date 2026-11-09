From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: taskwarrior3
Date: Mon, 09 Nov 2026 17:14:19 +0000
Message-ID: <585586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/585586
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Build from master:
```
nix build github:nixos/nixpkgs#taskwarrior3
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/352703378

### Relevant log output
```console
error: linking with `/nix/store/ii6p6kc1brz3vycqg88q4zb4xd2dmqwp-gcc-wrapper-16.2.0/bin/gcc` failed: exit status: 1
  |
  = note:  "/nix/store/ii6p6kc1brz3vycqg88q4zb4xd2dmqwp-gcc-wrapper-16.2.0/bin/gcc" "-Wl,--version-script=/build/source/build/cargo/source_64e4d/x86_64-unknown-linux-gnu/release/deps/rustcoPlz8C/list" "-Wl,--no-undefined-version" "-m64" "/build/source/build/cargo/source_64e4d/x86_64-unknown-linux-gnu/release/deps/rustcoPlz8C/symbols.o" "<17 object files omitted>" "-Wl,--as-needed" "-Wl,-Bstatic" "/build/source/build/cargo/source_64e4d/x86_64-unknown-linux-gnu/release/deps/{libflate2-d137e2a9ff3b609e,libminiz_oxide-942f365168cd4390,libsimd_adler32-70190306feb8b2e2,libstrum-463876f5db3f595e,libserde_with-60257e9fef865775,libglob-c840beeac9d4234b,libaws_sdk_s3-b13b52f81374158d,liblru-16675c1b851a6e0f,libaws_smithy_checksums-a37747025b8405ee,libcrc_fast-237a0f80f9a32e1f,libcrc-3df904304806180d,libcrc_catalog-28aca6257949955b,libmd5-bb8b2e5b94a4737a,libsha1-26f36732c60dd579,libaws_config-febb3e21e7376c2a,libaws_sdk_sts-0477b22b48206936,libaws_smithy_query-7d7d42a8dfdb1786,libaws_smithy_xml-4c3c6236cc6bb2ed,libxmlparser-28422fd03bc44d8f,libregex_lite-699e59b782028b06,libaws_runtime-d6d183dfe9ce8645,libaws_sigv4-0deeef218090d537,libaws_smithy_http-1a7ce6f5d1b86819,libaws_smithy_eventstream-0fd6204c92e00227,libcrc32fast-07b4482aadcffea1,libsha2-1dadbc7688a231dc,libcpufeatures-607a770e1489af3d,libhmac-e3b5d284d65b4e6f,libdigest-457313b5cc941bad,libctutils-c2d6c5a1e1cd50f7,libcmov-aaebb5ad898dcc6f,libconst_oid-00416ad8cf6142be,libcrypto_common-3ac70cfb47a570b1,libblock_buffer-5e1ba1275bc35dd0,libhybrid_array-8cd3c50e14018aa6,libaws_smithy_json-3cec7349b296f2b9,libaws_smithy_runtime-01e86ab93700fa7e,libfastrand-155f2bddee8e1567,libaws_smithy_observability-f03e8328f4896c62,libaws_types-41be51ce88b7339f,libaws_credential_types-bfd99436a605475d,libaws_smithy_runtime_api-d0be70295bc73f1f,libaws_smithy_async-abf6d6fc7324ea5e,libaws_smithy_types-abed5242af4e0a8c,libpin_utils-dc404ecae2a437d7,libbytes_utils-7fc8746e3ff7fe19,libeither-f467f2167b6f405c,libhttp_body-c98673f18c59228b,libhttp-e4406e41090517dc,libfnv-b939bbaa9d2d4d9e,libbase64_simd-2e32a8b814d6203f,liboutref-0404812afe6befa9,libvsimd-eb25e2e18f20e51a,libgoogle_cloud_storage-b68d736d5b724211,libhex-d44cd9884d2e3563,libsha2-e5eeac8c0ab6760b,libcpufeatures-2e38367d3f80e09b,libdigest-daf1930058375f86,libblock_buffer-94e3cb7729c46436,libcrypto_common-bec6014a04b7dae8,libgeneric_array-2266f17bebae1158,libtypenum-5cb26a42d53bee7a,libregex-60fcdd105c4b7245,libregex_automata-caf3da84497959a5,libaho_corasick-d25c89f0aa03369e,libregex_syntax-ac77977efa02878c,libpkcs8-1f65f1540952dbf0,libspki-f1bf039c6fc70d02,libder-34f5f70c18386a1c,libpem_rfc7468-fc03fd59239b6413,libbase64ct-53cdf456b81241d6,libconst_oid-a78cebff802d9443,libreqwest_middleware-10f0bf69a5388325,libgoogle_cloud_auth-10beeca5401cd583,libhome-19d95eb04dcdf0e1,liburlencoding-34d621f4269331cf,libjsonwebtoken-66469b54f055ace4,libpem-f67ebe8842b69d9e,libsimple_asn1-7f20058d4bb20e5f,libtime-2075050672d3c055,libtime_core-f9c5fb18baacc522,libnum_conv-88b4e5af9a0f10de,libderanged-af900ab8ca416ef8,libpowerfmt-7654682397a9fcbd,libnum_bigint-910359203af289fe,libnum_integer-b2838603c6cbd580,libgoogle_cloud_metadata-81d979a737bc2595,libthiserror-31ebf3142e7c202e,libbase64-5d1b4fda4b465159,libgoogle_cloud_token-93e58142bbaa25d5,libreqwest-89249dab96b02647,libserde_urlencoded-071b27c99967c780,libryu-2b2cb59ded9b77fc,libhyper_rustls-4794d83fcba297ac,libwebpki_roots-308271b5503bac9b,librustls_native_certs-569ec4e903fa6d46,libopenssl_probe-fb4683bfae5bb0cb,libtokio_rustls-5ffc8b91a0bff8f7,librustls-4799b3e9238a3576,libsubtle-a8f032ec7090023c,libwebpki-d2803d23140ee3cf,librustls_pki_types-35bf5831a2185622,libzeroize-c4c999a07a8b583c,libencoding_rs-6b2ea43a046bde1d,libserde_json-f6cefbc437adc70e,libmemchr-dcddfd0bf12cd42c,libzmij-71a48c9422a6405e,libmime_guess-b8358c62fa3c6d7b,libunicase-a9185a1e5afb3668,libmime-69678ecce4c34d4e,libtower_http-9a6766fe1db2fdc6,libtower-abc0d927ef822e76,libtower_layer-85e987636bad9b6d,libhyper_util-defb2520316bfa10,libbase64-c9b083a9dfb5d139,libipnet-a0315a8af5e4af43,libtower_service-47dbfa94ef98acd6,libtracing-dd4bccd6a4802f2a,libtracing_core-be632d28f06fac50,libonce_cell-711558f434b2b9da,libhyper-070461b3cbb51e60,libwant-408b62ca60e86a7a,libtry_lock-a657705ea5b77b89,libhttparse-22bd262e30f3877f,libatomic_waker-6db2576c4054e1ff,libfutures_channel-c966b4170b3f4c93,libfutures_util-b7d8950dc27a421c,libslab-8c3eef125103e125,libfutures_task-d68f2290ee2fb7e9,libtokio_util-ecd6d3c37d8b3984,libfutures_sink-ef2ae8eed04dd077,libtokio-9b8288f035b9ca61,libsocket2-4e71f6cf405093a4,libmio-944c721ff499909d,libparking_lot-d0b6eb25747d160b,libparking_lot_core-d65cd53ccd2a968b,liblock_api-25eb497d2e53ac09,libscopeguard-71bc1d020269b11e,libhttp_body_util-2434683d289b70f8,libpin_project_lite-8955c29c9b2817ac,libhttp_body-92111b75599a06f8,liburl-392aa70a02104c1d,libidna-0a2e867073a3b7ca,libidna_adapter-dfe419172b630b36,libicu_properties-cb6bcc69fa794fde,libicu_properties_data-4fce4b0f1a0a95fa,libicu_normalizer-9f07702a74cf75f7,libicu_normalizer_data-397937b122bc92c2,libicu_collections-9e0470afb59f6a10,libutf8_iter-0ad34bc8aab1c151,libpotential_utf-68435bfb4579bdb8,libicu_provider-461eef4ace44f8c2,libicu_locale_core-cbdf46d6075f6b3a,libtinystr-7d3315c14f0c2be1,liblitemap-d1c7d67d407889f9,libwriteable-293d2ac4e8f66bdf,libzerovec-87e6263d21840a87,libzerotrie-a19e9f2469eb8013,libyoke-bf015793b8619ee3,libstable_deref_trait-eeb769560d7bf13c,libzerofrom-e8d9930feacf6c62,libform_urlencoded-c04857d6a07eefd0,libpercent_encoding-428de9c22c1cc5b9,libhttp-2593b81be5bde28a,libitoa-95576cafe275c720,libbytes-aad64bcac1dec410,libsync_wrapper-b2ccabb3bcae0f6b,libfutures_core-b4dd3c5e3d5f4eca,librusqlite-ef8467b5fc03e28c,libbitflags-435e417395f397fd,libsmallvec-4aa5486a4fe3cab1,libhashlink-1a444aad6be8b27f,libhashbrown-fe5c408e642333b8,libequivalent-3eec6fd304393144,liballocator_api2-1bb1e4e26e3a550e,libfoldhash-18a20e05f5574836,liblibsqlite3_sys-2f8b6b5fbb927d72,libfallible_streaming_iterator-95db71c26d38893d,libfallible_iterator-8c7df0101c591be7,libring-a373901eb519d49f,libgetrandom-97b81272c702d8d9,libuntrusted-c2f2400769deb8f4,liblog-f2116c4129522630,libanyhow-4172f9cee6a3e3ae,libchrono-68dc22234983abd5,libiana_time_zone-d68175b90d4bbff3,libnum_traits-8645351f54bbd8c4,libserde-93747dbf58e10c7a,libthiserror-4c4e2cb094750809,libuuid-cd2d1ad6563427ba,libgetrandom-9dcf126d9420504b,liblibc-89a711a125b0cfee,libcfg_if-9554358b281439c9,libserde_core-7ca40be7d397ea5b}.rlib" "<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib/{libstd-*,libpanic_unwind-*,libobject-*,libmemchr-*,libaddr2line-*,libgimli-*,libcfg_if-*,librustc_demangle-*,libstd_detect-*,libhashbrown-*,librustc_std_workspace_alloc-*,libminiz_oxide-*,libadler2-*,libunwind-*,liblibc-*,librustc_std_workspace_core-*,liballoc-*,libcore-*,libcompiler_builtins-*}.rlib" "-Wl,-Bdynamic" "-lsqlite3" "-lgcc_s" "-lutil" "-lrt" "-lpthread" "-lm" "-ldl" "-lc" "-L" "/build/source/build/cargo/source_64e4d/x86_64-unknown-linux-gnu/release/deps/rustcoPlz8C/raw-dylibs" "-Wl,--eh-frame-hdr" "-Wl,-z,noexecstack" "-L" "/build/source/build/cargo/source_64e4d/x86_64-unknown-linux-gnu/release/build/ring-06d0f6d9fefadd36/out" "-L" "<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib" "-o" "/build/source/build/cargo/source_64e4d/x86_64-unknown-linux-gnu/release/deps/libtaskchampion-4525da8e5ec27fb9.so" "-Wl,--gc-sections" "-shared" "-Wl,-z,relro,-z,now" "-Wl,-O1" "-Wl,--strip-debug" "-nodefaultlibs"
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: /nix/store/45qppvrgigcmyjina7a6p82f2pf5kzmr-binutils-2.46/bin/ld.bfd: cannot find -lsqlite3: No such file or directory
          collect2: error: ld returned 1 exit status
          

error: could not compile `taskchampion` (lib) due to 1 previous error
make[2]: *** [src/taskchampion-cpp/CMakeFiles/_cargo-build_taskchampion_lib.dir/build.make:70: src/taskchampion-cpp/CMakeFiles/_cargo-build_taskchampion_lib] Error 101
make[1]: *** [CMakeFiles/Makefile2:539: src/taskchampion-cpp/CMakeFiles/_cargo-build_taskchampion_lib.dir/all] Error 2
make: *** [Makefile:166: all] Error 2
```
### Additional context

I think it is related to this tracking issue: https://github.com/NixOS/nixpkgs/issues/570938

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.1, NixOS, 26.11 (Zokor), 26.11pre1107793.1d060086d60c`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `not found`

### Notify maintainers

@oxalica @mlaradji @doronbehar @Necior @me-and

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/585586
