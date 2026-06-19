From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-rs: 0.8.4 -> 0.9.0
Date: Fri, 19 Jun 2026 13:10:10 +0000
Message-ID: <532924.c4751855976@nixpkgs.nixlore.dev>
In-Reply-To: <532924@nixpkgs.nixlore.dev>
References: <532924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532924#issuecomment-4751855976
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 532924`
Commit: `645789abbbdbed0867c2c8b9077ef546708de7d1`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- mistral-rs

---
### `aarch64-linux`

  :x: 1 package failed to build:

- mistral-rs

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- mistral-rs

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- mistral-rs

---

mistral-rs
<pre>test commands::run::interactive::tests::parse_files_and_message_trims_trailing_punctuation ... ok
test docgen::cli_reference_matches_committed ... FAILED

failures:

---- docgen::cli_reference_matches_committed stdout ----

thread &#x27;docgen::cli_reference_matches_committed&#x27; (27314) panicked at mistralrs-cli/src/docgen.rs:227:5:
generated CLI reference is out of date:
  update.md: content differs
regenerate with: cargo test -p mistralrs-cli regenerate_cli_reference -- --ignored
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    docgen::cli_reference_matches_committed

test result: FAILED. 8 passed; 1 failed; 1 ignored; 0 measured; 0 filtered out; finished in 0.01s

error: test failed, to rerun pass `-p mistralrs-cli --bin mistralrs`</pre>

---

mistral-rs
<pre>test commands::run::interactive::tests::parse_files_and_message_trims_trailing_punctuation ... ok
test docgen::cli_reference_matches_committed ... FAILED

failures:

---- docgen::cli_reference_matches_committed stdout ----

thread &#x27;docgen::cli_reference_matches_committed&#x27; (26931) panicked at mistralrs-cli/src/docgen.rs:227:5:
generated CLI reference is out of date:
  update.md: content differs
regenerate with: cargo test -p mistralrs-cli regenerate_cli_reference -- --ignored
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    docgen::cli_reference_matches_committed

test result: FAILED. 8 passed; 1 failed; 1 ignored; 0 measured; 0 filtered out; finished in 0.01s

error: test failed, to rerun pass `-p mistralrs-cli --bin mistralrs`</pre>

---

mistral-rs
<pre>erotrie-024bed0b4d57f5e4,libform_urlencoded-5a0ce0fb21aa748a,libpercent_encoding-5da8c79035c88341,libhttp-2daba63cb5c8f8e0,libbytes-d440082dfa3e12ba,libsync_wrapper-087311ff41705dd3,libfutures-9b290937cb9ef44a,libfutures_executor-d438b046bbb3a4b0,libfutures_util-fc6dd1caaf6dcc3e,libfutures_io-1eeacaa839c846f4,libslab-5415dd1d91496b2f,libfutures_channel-5c5227360da7635e,libpin_project_lite-299026a1d2e5c930,libfutures_sink-ce787c2fb3b1076d,libfutures_task-eb3aaac2fde72a39,libpin_utils-93cbf24415e4018b,libfutures_core-0ef254f95679af33,libindicatif-3424e459cf734a46,libportable_atomic-fd5d0c438514c447,libnumber_prefix-c0f8962643a67ac2,libconsole-ec32906ac6fd0576,libunicode_width-5a3334806a78203a,libcandle_core-dbe5d95a0a735e10,libnum_cpus-af11ad4db3d152e0,libmemmap2-9b1b5b157c28afab,libzip-34002f9a38b470fe,libtyped_path-214077b41d899e08,libcrc32fast-28f90a73eeb3f362,liblibm-029b9e50450702ef,libyoke-c2558c77d368a6b8,libzerofrom-eaf1e3709d4452b0,libstable_deref_trait-db3d7a91bb7b64c5,libsafetensors-c04625c9911019b8,libtokenizers-5ed128ad2f6f998e,libesaxx_rs-4847651ee59651af,libthiserror-2ceb77ee5a25b2a2,libregex-63ff0fd0902a05db,libregex_automata-b631e74f35cae2e5,libaho_corasick-035502913f9bc43e,libregex_syntax-37a32c971b499c23,libunicode_normalization_alignments-f1619f96f1dd07d2,libsmallvec-328f77c03d6c6ece,libspm_precompiled-aadb66d1e6343ce9,libbase64-217ee42785ebf24c,libunicode_segmentation-e3ba590085f46a81,libnom-21dc6431ad7677bd,libunicode_categories-4dcd7da966d4b30e,libdary_heap-906722587907656d,libcompact_str-18ba827bc484c6bb,libryu-c541e1d498ee37d9,libstatic_assertions-8b06898f49566628,libcastaway-d1df9f05efeb6dd0,libserde_json-6f0a3c0a0d0be17e,libmemchr-330efe9d82f70a9f,libitoa-596f3acf16ed7842,libzmij-1b23f3357caccf73,libindexmap-a3f039223f9f3ffe,libhashbrown-c9ae505a1cba5f97,libequivalent-1cd43d449f71fea5,liballocator_api2-0d705d68ef763d60,libfoldhash-a465cea8ab407553,libmonostate-f6b46092326fa1b1,libmacro_rules_attribute-4c9a035e17e96d09,librayon_cond-16020052bd5559d7,libitertools-f9e71066f502a80e,libonig-9a8b670ec06fedab,libonig_sys-e3127b3faf194edc,libahash-b5eab9d9b2490c00,libderive_builder-4aaf9ecddf5bc528,liblog-75a98212ee249bb4,libgemm-2e49478213810d4d,libgemm_c32-880d331b5104be33,libgemm_c64-ecbea904c37aee09,libgemm_f64-183137151503faac,libgemm_f16-04b73549a4629ce3,libgemm_f32-1735af278d726f75,libgemm_common-fdab06dab565a687,libonce_cell-482c1a242e2480ce,libpulp-871763c49ade2351,libnum_complex-c39595ad69f787e6,libdyn_stack-9025d25f9cc73e87,libraw_cpuid-08e2feccd78fc6cc,libsysctl-21684e8147c5c174,libthiserror-5a70f599db2365d7,libbitflags-b4ce92062a4c5cd4,librayon-6374831ec876aaef,librayon_core-656d8d0bc5a5cc6e,libcrossbeam_deque-4beda43e75e5629b,libcrossbeam_epoch-3735c986d988fe6d,libcrossbeam_utils-5e0c7941d8ddee7f,libeither-43ed63d6306a876e,libserde-8ecd622ea8d42cee,libserde_core-0d0fbcab8bbce411,libfloat8-94606e4f0e14089b,libbyteorder-bea01f4f5a468fd3,libhalf-0abd6ba2b0374a48,librand_distr-763ff1307b358285,librand-5037a37d5fa9c7f1,librand_chacha-fc0342f365299de8,libppv_lite86-cf2c9ddc658eabde,librand_core-6349d218519f6470,libgetrandom-7e97d12e3056b4fd,liblibc-6328e1294a7dee63,libcfg_if-fdd588d5e12a672c,libnum_traits-d1320d398fe8b855,libzerocopy-7c3145c0eed720c5,libbytemuck-1a3a89f955856e0e,libanyhow-62117bdf12622329}.rlib&quot; &quot;&lt;sysroot&gt;/lib/rustlib/x86_64-apple-darwin/lib/{libstd-*,libpanic_unwind-*,libobject-*,libmemchr-*,libaddr2line-*,libgimli-*,libcfg_if-*,librustc_demangle-*,libstd_detect-*,libhashbrown-*,librustc_std_workspace_alloc-*,libminiz_oxide-*,libadler2-*,libunwind-*,liblibc-*,librustc_std_workspace_core-*,liballoc-*,libcore-*,libcompiler_builtins-*}.rlib&quot; &quot;-lobjc&quot; &quot;-framework&quot; &quot;IOKit&quot; &quot;-framework&quot; &quot;CoreFoundation&quot; &quot;-framework&quot; &quot;Security&quot; &quot;-framework&quot; &quot;SystemConfiguration&quot; &quot;-framework&quot; &quot;CoreFoundation&quot; &quot;-lonig&quot; &quot;-liconv&quot; &quot;-lSystem&quot; &quot;-lc&quot; &quot;-lm&quot; &quot;-arch&quot; &quot;x86_64&quot; &quot;-mmacosx-version-min=14.0.0&quot; &quot;-L&quot; &quot;/nix/var/nix/builds/nix-10102-2901820535/source/target/x86_64-apple-darwin/release/build/aws-lc-sys-48c38677e2830a3f/out&quot; &quot;-L&quot; &quot;/nix/var/nix/builds/nix-10102-2901820535/source/target/x86_64-apple-darwin/release/build/ring-ee2a5da83fc6c424/out&quot; &quot;-L&quot; &quot;/nix/store/jv8axp66kqm0v48m9j5p1ricsr0i0alr-oniguruma-6.9.10-lib/lib&quot; &quot;-o&quot; &quot;/nix/var/nix/builds/nix-10102-2901820535/source/target/x86_64-apple-darwin/release/examples/code_execution_approval-aca7f720cde1fe57&quot; &quot;-Wl,-dead_strip&quot; &quot;-nodefaultlibs&quot; &quot;/nix/var/nix/builds/nix-10102-2901820535/source/target/x86_64-apple-darwin/release/examples/code_execution_approval_audit_data.o&quot; &quot;-Wl,-u,_AUDITABLE_VERSION_INFO&quot;
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: ld: can&#x27;t write to output file: /nix/var/nix/builds/nix-10102-2901820535/source/target/x86_64-apple-darwin/release/examples/code_execution_approval-aca7f720cde1fe57, errno=28
          clang: error: linker command failed with exit code 1 (use -v to see invocation)

error: could not compile `mistralrs` (example &quot;code_execution_approval&quot;) due to 1 previous error
warning: build failed, waiting for other jobs to finish...
error: linking with `/nix/store/rp3shfv6zk8m02lf4xm5nbkiyb586pv4-clang-wrapper-21.1.8/bin/cc` failed: exit status: 1
  |
  = note:  &quot;/nix/store/rp3shfv6zk8m02lf4xm5nbkiyb586pv4-clang-wrapper-21.1.8/bin/cc&quot; &quot;/nix/var/nix/builds/nix-10102-2901820535/source/target/x86_64-apple-darwin/release/examples/rustcsekWo0/symbols.o&quot; &quot;&lt;17 object files omitted&gt;&quot; &quot;/nix/var/nix/builds/nix-10102-2901820535/source/target/x86_64-apple-darwin/release/deps/{libmistralrs-e70cd081451d4a68,libschemars-7ae0f59b53a1d0f6,libdyn_clone-efe7e23f7f634a83,libref_cast-af4dd48b4e2677dd,libmistralrs_core-ab4df4551a93ea0e,libserde_saphyr-3b0db7ef6800b60d,libencoding_rs_io-8d12b24f1ea3acb7,libnohash_hasher-1b52c2146a21c9ed,libannotate_snippets-ed8a46b9dd2537f5,libsaphyr_parser_bw-9f92d8939d0d36db,libsmallvec-68d1af2325ae9ea7,libarraydeque-68a7e3f998d218fb,libgalil_seiferas-d6c4327705164628,libunchecked_index-dbee5225a47f8bb2,libdefmac-ed533a5bf095eb44,libtokio_rayon-a54364d04589deed,libtoktrie_hf_tokenizers-36118fb28d7fd307,libminijinja_contrib-3238688c6193ec7e,libserde_plain-0177e0513e1ea611,liburlencoding-643421be38eab5bb,libtoml-3056f44d14f567dc,libtoml_writer-0ddd01fb0d1eb5b8,libtoml_parser-a1920086c59c4ae7,libwinnow-be12a450091fd0d3,libserde_spanned-5cea5afd250eb774,libtoml_datetime-181fa097e76dfb7d,libmistralrs_code_exec-8ae43bd905417862,libtempfile-352b9a883fa69af9,libfastrand-22073b4f52ac9bf2,libmistralrs_sandbox-0ef776322b583246,libstatrs-00fe8ddb7dde3719,libnalgebra-1546912189684ed9,librand_distr-e0db0f00ef2b21e4,libmatrixmultiply-9deb8f7259567b7c,librawpointer-91937d263999922d,libsimba-3ce64507ebee3604,libwide-f03882661eec41cf,libsafe_arch-8c4c3088ce375027,librand-05db9e1da3ea9c24,librand_chacha-7aa4ecf6cc27bb58,librand_core-f1206027132e0f7a,libapprox-e3b78dde9c769756,librubato-8a3ec89c0d25082c,librealfft-9fbc958669e5eab3,librustfft-1e5f14d09d504c95,libprimal_check-750f487862c69c52,libtranspose-85ee7eadc40e41e1,libstrength_reduce-6405b475d263af18,libapodize-d41a2e14d826033f,libmistralrs_vision-8b5457aedab41b1a,libtqdm-cbdcc0045839adf8,libcrossterm-7208b358f34f95e4,libsignal_hook_mio-15edf61f61753154,libsignal_hook-74666dbc77ad6239,libmio-53da2a7e3fac8607,libtracing_subscriber-ec72af7a0efb936f,libsharded_slab-a0bd4c854c72f6ce,libmatchers-2b4c60222572849c,libnu_ansi_term-d96cd346085cadeb,libthread_local-f71a1992801de5e6,libtracing_log-4fb569c3a71b1722,libmistralrs_audio-2a2943a93ef146b4,libhound-a132baa011299a43,libsymphonia-9cd91237ca0f5f7c,libsymphonia_format_riff-d975f0fe5424459d,libsymphonia_format_ogg-2aa1521b4e0f827f,libsymphonia_format_isomp4-8b728efc9137ac9c,libsymphonia_codec_vorbis-b7755066b6820855,libsymphonia_codec_pcm-62d181432f3e890c,libsymphonia_bundle_mp3-45ddbb843afb21df,libsymphonia_bundle_flac-a1bde076b22609b8,libsymphonia_utils_xiph-be35ad449b5e3ff8,libsymphonia_metadata-7dbbf021cc5c6686,libsymphonia_core-6485c83ef90c86b1,liblazy_static-5606799ada0bec14,libbitflags-6f02fb3e11bc39b1,libopenai_harmony-380892f78412b261,libbstr-b7e673ed5b4f4586,libserde_with-6bd6ebe93d12f237,libsha2-6720d459cfdc0c20,librustc_hash-eb5931c0ee03c1eb,libfancy_regex-5d567a3ff0fd93e6,libbit_set-5bd539673cdfc111,libbit_vec-0cb79aea68671192,libas_any-56225b2609568eb9,libindicatif-0526798206d4299a,libunit_prefix-9012c8ddff04c2a2,libconsole-d0f49c611498a82a,libminijinja-ff834d7722c9c562,libmistralrs_mcp-4d32e7d9fde2290f,libreqwest-ac2f73dbe433f8be,librustls_platform_verifier-48b7df1c19276216,libutoipa-63aef094c2a292eb,libtokio_tungstenite-9f8c964b40af8001,libtungstenite-de5a84d128357535,libdata_encoding-14a9c60473a1c963,libsha1-d69ee35c88e3ccf9,libcpufeatures-1cecf63c18164791,libdigest-6a96468c4292e9a6,libblock_buffer-ba5585e983f2a31b,libcrypto_common-6c486930ed25d270,libgeneric_array-5a77787a78ee1202,libtypenum-a44be3ed5df3f635,librust_mcp_schema-654d00fa92bd93e3,libserde_big_array-0da394f68e275a49,libsysinfo-76fa67073b7cf898,libobjc2_io_kit-2fc121cd6aec90b3,libobjc2_core_foundation-13cfc928e043e0e9,libcsv-10c2e3c7922f6dfc,libcsv_core-3dc4f575490e243c,libclap-01ce313b19181e83,libclap_builder-1e4fc181fc8a9991,libterminal_size-e8697ee6f31a97d4,librustix-d61ce21963b8a132,libstrsim-d76afe4e19d9ec8c,libanstream-9a511bf96d4f06e3,libanstyle_query-eff96124fd099009,libis_terminal_polyfill-872725270e95bebd,libcolorchoice-668f96d4982b4ea3,libanstyle_parse-9d2bd835fcf16b9e,libutf8parse-a24dd19a37dd9ad8,libclap_lex-45905d02754ab102,libanstyle-652d7713a6412f07,libscraper-51774fdbf6b43e57,libego_tree-7581f8e6ea54f829,libselectors-3e286240bdf43d79,librustc_hash-300d3e8bc2dd0080,libservo_arc-5d545e2cb53d31fe,libderive_more-a152865f2481ff5c,libcssparser-e1f3f86c734db7c2,libdtoa_short-3a5984b7c9794541,libdtoa-2fe4bf0c1aefb468,libhtml5ever-8e2a787d9777737b,libmarkup5ever-0a916c001555eaad,libtendril-489f4bb81b205322,libfutf-93a4e510f6d857dc,libmac-b36eacc2c4506b0f,libhtml2text-92432f0350b11de5,libhtml5ever-1b3379df0b03f548,libmarkup5ever-04ca857ea8afe0bd,libweb_atoms-435f6d87fb5ca047,libstring_cache-bfde32a9a9d775cb,libprecomputed_hash-a3858b887e797217,libphf-7e0a7a4b34d484c2,libphf_shared-6c62784c9813e3ab,libtendril-e1301852741fe581,libdebug_unreachable-32737c45b1632126,libutf8-fd457f24a1edb7a4,libtokenizers-bdf1563c7970fac2,libfancy_regex-26a5af0a88851423,libbit_set-1b2a39eeb7a9ea82,libbit_vec-1981da6e2d19b647,libbm25-1db548d77623b3f8,libdeunicode-dee038f9a5cac9f8,libstop_words-f7f41a84bde2c947,librust_stemmers-39a8796c8cfba614,libcached-d85802b0394a95b9,libweb_time-1ca0157056180f7f,libcached_proc_macro_types-3f2d2754aa8dc659,libfxhash-ba29130a0cb2d760,libimage-3313d35506fed4bf,libimage_webp-a8ebc0cdbd357223,libqoi-0d1de79409d669d4,libmoxcms-aba58b33ca9a93d9,libpxfm-40515ae801891620,libtiff-61081868af1bcf13,libfax-4baf7fced38b7905,libzune_jpeg-80bf6af449fd3e1b,libzune_core-a215c1f272c80bc7,libpng-5d4bfa2bdd614d57,libfdeflate-b3bbf4ed9a384e46,libexr-8abd50a4773d62e9,libzune_inflate-351635ea123d9ffd,libbit_field-3a059f36a14da982,liblebe-cb0f4b515ddaa843,libzune_jpeg-d1845609f6401a56,libzune_core-3610eaf8c2324f77,libgif-97ccb0276fe82614,libcolor_quant-c63672b7effdcc54,libweezl-71960b79482f4ea1,libbyteorder_lite-d2b97314871cfb02,libravif-287cf5f5c6afb4fe,libloop9-27da11f23d30adcc,libavif_serialize-883af6cad2634c2a,libquick_error-24e4b923197fe84d,librgb-3ba53c2b695de57a,librav1e-d3f1d25f30604d70,libprofiling-946fb4e6ad1b8cd7,libav_scenechange-aec4543d08017251,liby4m-6dceaac16f7ba1c2,libaligned-ff5a2580775bb9d9,libas_slice-f88fa31680b30c37,libav1_grain-344443c175cd78f2,libnom-4776d39ae7e4ba1f,libmaybe_rayon-bf8019bcf999d055,libv_frame-7d907b659a529789,libaligned_vec-a4a35689e9781990,libequator-7dcd882c30f83538,libbitstream_io-6b8c0f7a81ae698c,libimgref-bd5fc5f58a65642b,librand_isaac-c076a644c607c9f4,libllguidance-0debc7be3ba76ec8,libderivre-1586308d90f03934,libstrum-d0a76807206c58cf,libtoktrie-dfff616877b75f03,libinterprocess-c7b05c76a66011b4,libmistralrs_quant-88817e221391bf26,libcandle_nn-b38f1a029e68a52c,libpyo3-de8127b1f35d7357,libhashbrown-02a05ccba5cb399c,libfoldhash-b16aeffb0f4a57f0,libmemoffset-d1efcaa0648312c3,libpyo3_ffi-40ec886b57b73ac8,libuuid-d4d3408eab322907,librust_decimal-74af1953d4256f57,libarrayvec-22daab8a9320e378,libordered_float-d7d3a6da782b5015,libnum_rational-1da36c9269366e5e,libeyre-f9c29777369c958f,libindenter-adf3cd45b90f0b5c,libchrono_tz-ae4c25337b040562,libphf-07fb2d3982951c17,libphf_shared-e9a769bed84b3411,libsiphasher-d40456723437dacf,libchrono-fe81a765799a8727,libiana_time_zone-d6d0b102b2473fd2,libbigdecimal-b86a6d575c6ba861,libnum_bigint-d548d934fd4363d9,libnum_integer-54cb4355758ca35a,libunindent-df8ababf7f14243f,libhf_hub-8d01728b162dd532,libdirs-2d2a03a619c0bfad,libdirs_sys-c261dafccddcd7fa,liboption_ext-4ddc6646dc26793b,libureq-a044d26c981c354c,libwebpki_roots-ee81dff557c5ef5d,libsocks-8562beee6552928e,libflate2-9973aa87b0e91121,libminiz_oxide-8ab79d16d1f11372,libsimd_adler32-b148f71263cfe545,libreqwest-bee6e20a66d9b94f,libhyper_rustls-0abb4b9e3d0b89f4,libwebpki_roots-eedaa3826316a058,librustls_native_certs-f757bf7160d0c2e7,libsecurity_framework-3a80a8556fdf4e98,libcore_foundation-eb3429bb29b0bb30,libsecurity_framework_sys-02e7b92e0e40b311,libtokio_rustls-595c6017df9155f3,librustls-9877758fef725c09,libsubtle-ec5ac7d6e447e090,libwebpki-3812e5702bb350b2,libaws_lc_rs-a8f6b3aa8505a526,libaws_lc_sys-1ba18dc95e1925a6,libring-2e22a84569436cbe,libgetrandom-8cd2a26b5e1d2e2b,libuntrusted-5a20bfc6585f0da0,librustls_pki_types-646c921974a1f0b4,libzeroize-68db7b2ad5c0a216,libserde_urlencoded-a30d171105e1b869,libencoding_rs-93ac7c4be454d8e9,libtower_http-d60a05f7a092d206,libmime_guess-80b6e7df236e079e,libunicase-b1867422ea468236,libmime-776c0f1883f86676,libhttp_range_header-fb9337f75355e53d,libiri_string-36b6733334c0b253,libtower-63e7e8919a2b4233,libtower_layer-1d02a02419a299f7,libhyper_util-fe941b220e1c1089,libsystem_configuration-1eb68eec777243c2,libsystem_configuration_sys-3599656a41b83209,libcore_foundation-c91e3871e3fcf648,libcore_foundation_sys-b81aca321960ad57,libbase64-9aa5fd29cb6031c1,libipnet-c72f2c5e853b08f4,libtower_service-a261a1bc36a37338,libhyper-3b7d2381a020c6f9,libwant-d3082194c7631172,libtry_lock-cfe975cabc6417da,libhttparse-1b7733f299cb113a,libh2-eeb5003d57cc2cf5,libtracing-5dff33b32d113e86,libtracing_core-e577b2982b87eeea,libfnv-44803ef5027ba39f,libatomic_waker-64282acd2313489a,libhttpdate-7437509ac28e60d6,libtokio_util-e69aeee1f236424b,libtokio-4ac22e3d0899ed49,libsignal_hook_registry-00a8efc05fb04e1a,liberrno-3909f07376d294d9,libsocket2-d53d0f85fec5807d,libmio-b53928bdabbb79cc,libparking_lot-4f4b8f9f01f12f94,libparking_lot_core-ad346a7f8ff55f11,liblock_api-c5082acdc71c2490,libscopeguard-2269536371196d84,libhttp_body_util-c5d58dfa027451fc,libhttp_body-8863cdcce3a27452,liburl-7a529c6541bba4b5,libidna-6d60e25f2439120c,libutf8_iter-606e543b7b7dbd87,libidna_adapter-2b78513656ddfa9b,libicu_properties-0d92e46776affc22,libicu_properties_data-e217d69b0f4abc8f,libicu_normalizer-b73113d9bebf471b,libicu_normalizer_data-99c596d8232212fc,libicu_collections-da12d4774c521b83,libpotential_utf-fc0059976460ded7,libicu_provider-cd4065f4f9570422,libicu_locale_core-d5d6f6d3dce522b2,libtinystr-d71668febc9642c2,liblitemap-c046d6e7ab0d9121,libwriteable-c95445053b783775,libzerovec-52982767ad766a16,libzerotrie-024bed0b4d57f5e4,libform_urlencoded-5a0ce0fb21aa748a,libpercent_encoding-5da8c79035c88341,libhttp-2daba63cb5c8f8e0,libbytes-d440082dfa3e12ba,libsync_wrapper-087311ff41705dd3,libfutures-9b290937cb9ef44a,libfutures_executor-d438b046bbb3a4b0,libfutures_util-fc6dd1caaf6dcc3e,libfutures_io-1eeacaa839c846f4,libslab-5415dd1d91496b2f,libfutures_channel-5c5227360da7635e,libpin_project_lite-299026a1d2e5c930,libfutures_sink-ce787c2fb3b1076d,libfutures_task-eb3aaac2fde72a39,libpin_utils-93cbf24415e4018b,libfutures_core-0ef254f95679af33,libindicatif-3424e459cf734a46,libportable_atomic-fd5d0c438514c447,libnumber_prefix-c0f8962643a67ac2,libconsole-ec32906ac6fd0576,libunicode_width-5a3334806a78203a,libcandle_core-dbe5d95a0a735e10,libnum_cpus-af11ad4db3d152e0,libmemmap2-9b1b5b157c28afab,libzip-34002f9a38b470fe,libtyped_path-214077b41d899e08,libcrc32fast-28f90a73eeb3f362,liblibm-029b9e50450702ef,libyoke-c2558c77d368a6b8,libzerofrom-eaf1e3709d4452b0,libstable_deref_trait-db3d7a91bb7b64c5,libsafetensors-c04625c9911019b8,libtokenizers-5ed128ad2f6f998e,libesaxx_rs-4847651ee59651af,libthiserror-2ceb77ee5a25b2a2,libregex-63ff0fd0902a05db,libregex_automata-b631e74f35cae2e5,libaho_corasick-035502913f9bc43e,libregex_syntax-37a32c971b499c23,libunicode_normalization_alignments-f1619f96f1dd07d2,libsmallvec-328f77c03d6c6ece,libspm_precompiled-aadb66d1e6343ce9,libbase64-217ee42785ebf24c,libunicode_segmentation-e3ba590085f46a81,libnom-21dc6431ad7677bd,libunicode_categories-4dcd7da966d4b30e,libdary_heap-906722587907656d,libcompact_str-18ba827bc484c6bb,libryu-c541e1d498ee37d9,libstatic_assertions-8b06898f49566628,libcastaway-d1df9f05efeb6dd0,libserde_json-6f0a3c0a0d0be17e,libmemchr-330efe9d82f70a9f,libitoa-596f3acf16ed7842,libzmij-1b23f3357caccf73,libindexmap-a3f039223f9f3ffe,libhashbrown-c9ae505a1cba5f97,libequivalent-1cd43d449f71fea5,liballocator_api2-0d705d68ef763d60,libfoldhash-a465cea8ab407553,libmonostate-f6b46092326fa1b1,libmacro_rules_attribute-4c9a035e17e96d09,librayon_cond-16020052bd5559d7,libitertools-f9e71066f502a80e,libonig-9a8b670ec06fedab,libonig_sys-e3127b3faf194edc,libahash-b5eab9d9b2490c00,libderive_builder-4aaf9ecddf5bc528,liblog-75a98212ee249bb4,libgemm-2e49478213810d4d,libgemm_c32-880d331b5104be33,libgemm_c64-ecbea904c37aee09,libgemm_f64-183137151503faac,libgemm_f16-04b73549a4629ce3,libgemm_f32-1735af278d726f75,libgemm_common-fdab06dab565a687,libonce_cell-482c1a242e2480ce,libpulp-871763c49ade2351,libnum_complex-c39595ad69f787e6,libdyn_stack-9025d25f9cc73e87,libraw_cpuid-08e2feccd78fc6cc,libsysctl-21684e8147c5c174,libthiserror-5a70f599db2365d7,libbitflags-b4ce92062a4c5cd4,librayon-6374831ec876aaef,librayon_core-656d8d0bc5a5cc6e,libcrossbeam_deque-4beda43e75e5629b,libcrossbeam_epoch-3735c986d988fe6d,libcrossbeam_utils-5e0c7941d8ddee7f,libeither-43ed63d6306a876e,libserde-8ecd622ea8d42cee,libserde_core-0d0fbcab8bbce411,libfloat8-94606e4f0e14089b,libbyteorder-bea01f4f5a468fd3,libhalf-0abd6ba2b0374a48,librand_distr-763ff1307b358285,librand-5037a37d5fa9c7f1,librand_chacha-fc0342f365299de8,libppv_lite86-cf2c9ddc658eabde,librand_core-6349d218519f6470,libgetrandom-7e97d12e3056b4fd,liblibc-6328e1294a7dee63,libcfg_if-fdd588d5e12a672c,libnum_traits-d1320d398fe8b855,libzerocopy-7c3145c0eed720c5,libbytemuck-1a3a89f955856e0e,libanyhow-62117bdf12622329}.rlib&quot; &quot;&lt;sysroot&gt;/lib/rustlib/x86_64-apple-darwin/lib/{libstd-*,libpanic_unwind-*,libobject-*,libmemchr-*,libaddr2line-*,libgimli-*,libcfg_if-*,librustc_demangle-*,libstd_detect-*,libhashbrown-*,librustc_std_workspace_alloc-*,libminiz_oxide-*,libadler2-*,libunwind-*,liblibc-*,librustc_std_workspace_core-*,liballoc-*,libcore-*,libcompiler_builtins-*}.rlib&quot; &quot;-lobjc&quot; &quot;-framework&quot; &quot;IOKit&quot; &quot;-framework&quot; &quot;CoreFoundation&quot; &quot;-framework&quot; &quot;Security&quot; &quot;-framework&quot; &quot;SystemConfiguration&quot; &quot;-framework&quot; &quot;CoreFoundation&quot; &quot;-lonig&quot; &quot;-liconv&quot; &quot;-lSystem&quot; &quot;-lc&quot; &quot;-lm&quot; &quot;-arch&quot; &quot;x86_64&quot; &quot;-mmacosx-version-min=14.0.0&quot; &quot;-L&quot; &quot;/nix/var/nix/builds/nix-10102-2901820535/source/target/x86_64-apple-darwin/release/build/aws-lc-sys-48c38677e2830a3f/out&quot; &quot;-L&quot; &quot;/nix/var/nix/builds/nix-10102-2901820535/source/target/x86_64-apple-darwin/release/build/ring-ee2a5da83fc6c424/out&quot; &quot;-L&quot; &quot;/nix/store/jv8axp66kqm0v48m9j5p1ricsr0i0alr-oniguruma-6.9.10-lib/lib&quot; &quot;-o&quot; &quot;/nix/var/nix/builds/nix-10102-2901820535/source/target/x86_64-apple-darwin/release/examples/paged_attn-a353533cd6ad968a&quot; &quot;-Wl,-dead_strip&quot; &quot;-nodefaultlibs&quot; &quot;/nix/var/nix/builds/nix-10102-2901820535/source/target/x86_64-apple-darwin/release/examples/paged_attn_audit_data.o&quot; &quot;-Wl,-u,_AUDITABLE_VERSION_INFO&quot;
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: ld: can&#x27;t write to output file: /nix/var/nix/builds/nix-10102-2901820535/source/target/x86_64-apple-darwin/release/examples/paged_attn-a353533cd6ad968a, errno=28
          clang: error: linker command failed with exit code 1 (use -v to see invocation)

error: could not compile `mistralrs` (example &quot;paged_attn&quot;) due to 1 previous error
error: could not write output to /nix/var/nix/builds/nix-10102-2901820535/source/target/x86_64-apple-darwin/release/examples/uqff-40527b24dd1b396d.uqff.d7aa657508c6de57-cgu.06.rcgu.o: No space left on device

error: could not compile `mistralrs` (example &quot;uqff&quot;) due to 1 previous error</pre>

---

mistral-rs
<pre>   Compiling quanta v0.12.6
   Compiling rand_xoshiro v0.7.0
   Compiling serde_path_to_error v0.1.20
   Compiling objc2 v0.6.3
   Compiling zip v2.4.2
   Compiling evmap v11.0.0
   Compiling metrics-exporter-prometheus v0.18.3
   Compiling axum v0.8.8
   Compiling zopfli v0.8.3
   Compiling metrics-util v0.20.4
   Compiling rust-embed v8.11.0
   Compiling utoipa-swagger-ui v9.0.2
   Compiling mistralrs-flash-attn v0.8.12 (/nix/var/nix/builds/nix-24262-4273153211/source/mistralrs-flash-attn)
error: failed to write to `/nix/var/nix/builds/nix-24262-4273153211/source/target/aarch64-apple-darwin/release/deps/rmeta27jJha/full.rmeta`: No space left on device (os error 28)

error: could not compile `utoipa-swagger-ui` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...
error: failed to build archive at `/nix/var/nix/builds/nix-24262-4273153211/source/target/aarch64-apple-darwin/release/deps/libllguidance-a5c04f5ed56c0612.a`: No space left on device (os error 28)

error: could not compile `llguidance` (lib) due to 1 previous error</pre>
