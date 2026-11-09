From: "JonnieCache" <JonnieCache@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: samply
Date: Mon, 09 Nov 2026 11:34:49 +0000
Message-ID: <585403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/585403
X-GitHub-Login: JonnieCache
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Install `samply`.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/352698489

### Relevant log output
```console
error: linking with `/nix/store/ii6p6kc1brz3vycqg88q4zb4xd2dmqwp-gcc-wrapper-16.2.0/bin/cc` failed: exit status: 1
  |
  = note:  "/nix/store/ii6p6kc1brz3vycqg88q4zb4xd2dmqwp-gcc-wrapper-16.2.0/bin/cc" "-m64" "/build/samply-0.13.1.tar.gz/target/x86_64-unknown-linux-gnu/release/deps/rustcANIeLF/symbols.o" "<17 object files omitted>" "-Wl,--as-needed" "-Wl,-Bstatic" "/build/samply-0.13.1.tar.gz/target/x86_64-unknown-linux-gnu/release/deps/{libenv_logger-6a7aa5858f19b092,libenv_filter-cf3eb44c9252fed1,libregex-600a79efb24e5887,libhumantime-45017c74607e68fe,libshlex-2d207fb914536248,libctrlc-cb757424d954cc13,libnix_base32-fd5e9aba0404f7df,libopener-1554e97da79e8cdd,libbstr-bfd513c8d0c035a4,libregex_automata-37dd6ba6cab1bcd8,libaho_corasick-f3a430775bee2d35,libregex_syntax-53fd0f43035e333c,libos_release-426d086c088aa172,liblazy_static-37b75bbb0d920ea8,libuname-5cb084dd341862c8,libnum_cpus-12bfd60cae99f77c,libclap-2982eeed0f95800b,libclap_builder-85b66c36df950b10,libstrsim-5b870f9958a2f6e4,libanstream-3fabe14be53d85cd,libanstyle_query-3bec76192c18012a,libis_terminal_polyfill-10bc2dccad10baf0,libcolorchoice-99c04316ba880fc1,libanstyle_parse-f60d24541d96a42a,libutf8parse-0166f908961af647,libclap_lex-37ff5297562655d9,libanstyle-9c01c02e09459dec,libsamply_quota_manager-9b01a30d720cfddf,libbytesize-2af45a1aff088f7d,librusqlite_migration-9326b84fb2021229,librusqlite-c3caf299d6c541cc,libfallible_streaming_iterator-43923934161e9ad2,libhashlink-2fe1f14e15446acb,libhashbrown-6d8ad5beb87ef0fa,libahash-de6ed4a44eae7978,liblibsqlite3_sys-bc9a56ee976f8489,librand-30315ba624385b34,librand_chacha-57e2049ffa5e83ec,libppv_lite86-3e997914721383fa,librand_core-215dbf29c464014b,libplatform_dirs-cfd3069ba5e69974,libdirs_next-dd8c6fa769210b70,libdirs_sys_next-ec721a2add0dca79,libwholesym-e4064bce7de07b63,libsamply_api-4aec7a518509c9cc,libyaxpeax_arm-904bb642bbbda52a,libbitvec-cfd3f0b20d0aa39c,libwyz-2dd83b274ae276a2,libtap-e3fe4bdb0febf4ea,libradium-53ac88f9bf540da9,libfunty-379a7c79a93cc035,libyaxpeax_x86-18654ed498f286d4,libyaxpeax_arch-d3b70ecffb3ea714,libnum_traits-ef181f82523469e5,libsymsrv-6ae16a5af37b25eb,libcab-e97d42b640318712,libtime-bd17de6fc7137a39,libtime_core-bc6eae00afdcae4f,libnum_conv-dcf6e585d0acb460,libderanged-e7f04df9c00d4ebc,libpowerfmt-71aa9a4e8207f1a4,liblzxd-d409cd9614895ff9,libdirs-0c236c2d1b67dea0,libdirs_sys-181455b228df479a,liboption_ext-f8edbf14bf3b83a2,libscopeguard-b29aaab8488ef4cd,libfs4-28978b5c99f80bee,librustix-6acd9f31005d8a10,liblinux_raw_sys-48c0d691ece3e21c,libreqwest-2b5df47907c25ec2,libserde_urlencoded-1522ad3002288842,libbase64-b80eaa7518ea4f76,librustls_pemfile-95c33e99a8b7cae4,libipnet-5796ac66d5314ba9,libhyper_rustls-651afd99e4e03029,libwebpki_roots-efdc7e7bcff27f77,libtokio_rustls-507059489734f209,librustls-fa635ed39db9ba50,libsubtle-681515c22dcb34e5,libwebpki-69bb7331c0493b80,libring-39abb2f2c5e438cd,libspin-6b367bf385c9c149,libuntrusted-a25e040f2eba6e14,libzeroize-40a03d5ba35868b3,librustls_pki_types-f5c928393cc4b03f,libtower-2c5fb5824a6e3b68,libsync_wrapper-c59c8ed7a4be1a1c,libtower_layer-cb87156541e3114a,libhyper_util-d63d1c6d3d6bd955,libtower_service-52ac4fa8a416855f,libhyper-67139a15c64fda73,libwant-8d160c2e14f19a41,libtry_lock-23999d4b4c91d68b,libhttparse-87a72f78dede893c,libh2-981fc74589335214,libtracing-7342308abc3d3afb,libtracing_core-79d53a0718777c9e,libonce_cell-9ccdf8b26f7ff64f,libatomic_waker-5da9a2f9688d684d,libhttpdate-8d2cad1ab19bd223,libfutures_channel-18c1924ec16ca089,libtokio_util-32267a876f229f46,libfutures_sink-86c310905534c50d,libhttp_body_util-bab29a9f4d8ce231,libhttp_body-aa11928c3b3315fe,liburl-52bf5e585458c581,libidna-d75fa77e969f0e01,libidna_adapter-c47faa0b909c0a62,libicu_normalizer-06615567b535122f,libicu_normalizer_data-7774dbc0d4122bee,libwrite16-149dfc57b2b38055,libutf8_iter-7d91c7b567791ad3,libutf16_iter-79f51045fc938292,libicu_properties-91c1b7f9c09bc0aa,libicu_properties_data-aa5bd1243a2645ce,libicu_locid_transform-83449b5098f40582,libicu_locid_transform_data-a027a9707f6e3e5c,libicu_collections-4a51ab1dad3b5cbd,libicu_provider-517112f39aebc5f2,libicu_locid-375919049a84bac6,liblitemap-f2332ab874ac03a2,libtinystr-81018f5a466dfaf1,libzerovec-bdcc0cbc9d034060,libwriteable-b75aaa3cce47afad,libform_urlencoded-05a0feecedb59726,libpercent_encoding-5cbc3d5a24643683,libhttp-dec1709e2cc52920,libfnv-2c115c03703bd937,libasync_compression-36b44d9d0dcf0a6f,libbrotli-24e5ca2bb62639b2,libbrotli_decompressor-8df5de79ee09447e,liballoc_stdlib-cf5b8387f1010128,liballoc_no_stdlib-3e728f5e27355bcf,libfutures_util-e44158962191f065,libfutures_io-14cdb369bc769592,libslab-8e5bd6fbb7241254,libfutures_task-381c69ecfc2ca324,libpin_utils-3552f9f4b6fcfe8a,libfutures_core-944f12e84cb1b6fe,libsamply_symbols-b8d8b2c3dfd1a959,libsrcsrv-efb578c0a6df466b,liblzma_rs-c30f33a382b0d56f,libcrc-2b583063dd4453bb,libcrc_catalog-552b31b56d2fdf4b,libcpp_demangle-145fd5cbfeda9b7d,librustc_demangle-520d64f441a69576,libscala_native_demangle-fd68cef27b288be4,libaddr2line-4e18b99b0a277c55,libmsvc_demangler-381591b235e4e7d7,librangemap-bcc4b9b1b8b827b5,libyoke-533c03f3312e44ea,libzerofrom-3993ebc88fa03b11,libnom-9e2872deb06c4319,libpdb_addr2line-3c944459c27bd69f,libelsa-a48efb92bc8450db,libstable_deref_trait-3be3657de31c4546,librange_collections-90f44367400e8444,libref_cast-b07cf2c018cff031,libinplace_vec_builder-1929d875f53bda76,libsmallvec-77fb81eaa3fd2096,libbinary_merge-7f3bb9edfd195880,libpdb2-53c87f5e2dbe86ea,libscroll-a766eb01c020e264,libmaybe_owned-7111c5dcc3c5b049,libobject-aafcc90e02064008,libindexmap-424c88c6abbd513a,libequivalent-02fd807350dc79d3,libhashbrown-798aadb854f84bf7,libfoldhash-0fafa97be5c7bfa6,libruzstd-240eac1dee3f3227,libtwox_hash-42769e4c519fc449,libstatic_assertions-871fb73a6cd373d3,libflate2-71163d9c4d873c05,libminiz_oxide-0833abce13dfcec4,libadler2-d66fe6f87e56937d,libcrc32fast-0324b94fc1ff1c51,libmemmap2-7c8f653c5d8e1b84,libframehop-1f6abb7b674aca23,libpe_unwind_info-8c7b170391f1b89a,libzerocopy-e6cf39a381f01739,libarrayvec-d1ef513adad831e8,libfallible_iterator-5d82621251f0f83d,libmacho_unwind_info-4a815f5be8b706ae,libthiserror-0abc24dd9529d31e,libzerocopy-e7a5b40922941d58,libgimli-b20d3129de1ec71f,libtokio-e2ad1ddbbb03abfa,libsocket2-fd1dd01705acc034,libpin_project_lite-09e5ad35acb3b417,libfxprof_processed_profile-512b4e77520923cd,libserde_json-89da2097ea0961b3,libitoa-4a6b62662e68eb26,libryu-119f49916cbc72da,libfxhash-85c9c2cb6434a57b,libserde-648506120eb07cae,libdebugid-9bdbb7006408b25b,libuuid-ecd2c4b17da45ec9,libgetrandom-c9ddfd7772226150,libcrossbeam_channel-a31368439ba1bb51,libcrossbeam_utils-134adc2e7fd29dc8,libnix-d012320e264da1c7,libcfg_if-227248cbc1b29fa0,libmio-ade35cec0149b1fe,liblog-18ceb45cc5acb1a3,liblinux_perf_data-5740a990131544e9,libthiserror-77ca7550cc99aaa1,libprost-bc2df2421e788962,libbytes-3dae36d77bbff255,liblinear_map-840468ff5128d096,liblinux_perf_event_reader-6fe73ec881074b83,libmemchr-a7ef49cc5d32eeb5,libbitflags-464755da6e9a0387,libbyteorder-160a1ce465ffe560,liblibc-b06d1f55f8e6962d}.rlib" "<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib/{libstd-*,libpanic_unwind-*,libobject-*,libmemchr-*,libaddr2line-*,libgimli-*,libcfg_if-*,librustc_demangle-*,libstd_detect-*,libhashbrown-*,librustc_std_workspace_alloc-*,libminiz_oxide-*,libadler2-*,libunwind-*,liblibc-*,librustc_std_workspace_core-*,liballoc-*,libcore-*,libcompiler_builtins-*}.rlib" "-Wl,-Bdynamic" "-lsqlite3" "-lgcc_s" "-lutil" "-lrt" "-lpthread" "-lm" "-ldl" "-lc" "-L" "/build/samply-0.13.1.tar.gz/target/x86_64-unknown-linux-gnu/release/deps/rustcANIeLF/raw-dylibs" "-Wl,--eh-frame-hdr" "-Wl,-z,noexecstack" "-L" "/build/samply-0.13.1.tar.gz/target/x86_64-unknown-linux-gnu/release/build/ring-0ac4b1540f490c4e/out" "-L" "<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib" "-o" "/build/samply-0.13.1.tar.gz/target/x86_64-unknown-linux-gnu/release/deps/samply-958831193dd84e68" "-Wl,--gc-sections" "-pie" "-Wl,-z,relro,-z,now" "-Wl,-O1" "-nodefaultlibs" "/build/samply-0.13.1.tar.gz/target/x86_64-unknown-linux-gnu/release/deps/samply_audit_data.o" "-Wl,-u,AUDITABLE_VERSION_INFO"
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: /nix/store/45qppvrgigcmyjina7a6p82f2pf5kzmr-binutils-2.46/bin/ld.bfd: cannot find -lsqlite3: No such file or directory
          collect2: error: ld returned 1 exit status
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.1, NixOS, 26.11 (Zokor), 26.11.20261103.1d06008`

 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/wa9kz0gcy4wgakdv28p7i4jc7xkcbbky-source`

### Notify maintainers

@novalkun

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
GitHub: https://github.com/NixOS/nixpkgs/issues/585403
