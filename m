From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hydra-builder: fix cross-compilation
Date: Mon, 23 Nov 2026 14:00:23 +0000
Message-ID: <592138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592138
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


```
   Compiling strsim v0.11.1
error: linking with `/nix/store/ifybrwbk9v444cbc1nw2w40l7dfkxpjd-gcc-wrapper-16.2.0/bin/cc` failed: exit status: 1
  |
  = note:  "/nix/store/ifybrwbk9v444cbc1nw2w40l7dfkxpjd-gcc-wrapper-16.2.0/bin/cc" "-Wl,--version-script=/build/source/target/release/deps/rustcVqFsFg/list" "-Wl,--no-undefined-version" "-m64" "/build/source/target/release/deps/rustcVqFsFg/
symbols.o" "<8 object files omitted>" "/build/source/target/release/deps/rustcVqFsFg/rmeta.o" "<1 object files omitted>" "-Wl,--as-needed" "-Wl,-Bstatic" "/build/source/target/release/deps/{libsqlx_macros_core-fecfd1a5d6c4e4bd,libdotenvy-cd
3de6a2973e6241,libhex-63021dd36386b420,libheck-0c1f7aa13e693cdb,libsyn-f4d50e16c98af6d3,libsqlx_sqlite-5076b4dfe5da2b20,libfutures_executor-f45ad28d492a8c8e,libflume-3ac5cd73c3dd7c35,libspin-6814e65e4d7df415,libfutures_channel-cb2f4f56b467d
8c0,libfutures_intrusive-f7c182bc7f50ad25,libparking_lot-5d291ffa039a3539,libparking_lot_core-cbba18e7d842765d,liblock_api-8a44858217928d65,libscopeguard-9145e97431ae6924,liblibsqlite3_sys-1540848ad75c15fc,libatoi-918366463205ceaf,libnum_tr
aits-2fb28b45f08f32aa,libsqlx_core-babba0f4a36b73e1,libtoml-cc9eb15b2cc373d4,libtoml_edit-7bf95869bfe761eb,libserde_spanned-ce8b98a6e323089b,libwinnow-95a8ffa063f91d2c,libtoml_write-6a222d2053a77b25,libtoml_datetime-8d61bc24464b2d40,libthis
error-12e50dcdd7c1ab23,libindexmap-8340927e5f03be7a,libhashbrown-794eeb0527ffe104,libbase64-89f75f1e536af258,libsha2-942469bbc0447122,libcpufeatures-8046bfb16c150ca7,libdigest-7a46d9393c18ceed,libblock_buffer-106b48b3fa607540,libcrypto_comm
on-65f8a663b5beebd8,libgeneric_array-058f2badd9dff425,libtypenum-2956d40f091f17a6,libtokio-07b89e2528659787,libsocket2-261ca6d2adf4fa0a,libmio-2c6ea4413ddd49b0,liblibc-10c4af72c6b7a5ac,libbytes-cd6a7f2a4f85d923,libhashlink-19fe51fff95caae3,
libhashbrown-88256faa8352ccdc,libequivalent-ba38b053e3376fd7,liballocator_api2-849746d2fc00141f,libfoldhash-531103b44c593a2e,libserde_json-4a6ade7e11f4738f,libitoa-6d9ecced3ef8413d,libzmij-262b08d1a41bb802,liburl-b653cbb9ee321bc4,libidna-11
07aa02d10e96f0,libidna_adapter-51a2a56d902dfdec,libicu_properties-3d19121020090644,libicu_properties_data-ab0e9bcb9bb0443b,libicu_normalizer-fcac6b6cf0dd90c4,libsmallvec-7b54ee4583154479,libicu_normalizer_data-c81a68d4325406cc,libicu_collec
tions-2ba7363a263adeba,libutf8_iter-df3273e66053dbf7,libpotential_utf-bc9813e1acfca3aa,libicu_provider-7846003c3e26797d,libicu_locale_core-06b40c8b4aac8bca,libtinystr-17fef45acf33576e,liblitemap-7423b1dc4defacd2,libwriteable-afd94b012f95122
e,libzerovec-95c35fd45c5a6952,libzerotrie-b62fa4d02c2ff1f7,libyoke-d6c92c132e28e9a5,libstable_deref_trait-d55bfa59a75f463a,libzerofrom-87b3d3dcd80023e1,libform_urlencoded-878bb12dc6572427,libpercent_encoding-7acca95e0febd071,libtracing-61ac
8fbe16f5f623,liblog-9861a211ab2894fc,libtracing_core-be146c17d9404830,libonce_cell-fc2cf949008b515f,libcrossbeam_queue-6f59cd520abef7d6,libcrossbeam_utils-409feab06c1f50fc,libeither-9f484579056c871f,libserde-78e70e353344d1fd,libserde_core-9
6e4c1fff160d72f,libevent_listener-c5ba73279665df33,libparking-3a3cf2b97b818f13,libfutures_util-b25132319d966bb9,libmemchr-ff925a957f883479,libfutures_io-65884d4da61ef966,libslab-7c7d4ba8d56d8f94,libpin_project_lite-c0792c6a8e3960ea,libfutur
es_sink-6747353a926482e6,libfutures_task-766574d323e52f14,libfutures_core-715343072e4a9e98,libcfg_if-d657a918e5572cb8,libquote-ec54a33b820d0d1f,libproc_macro2-45f165e1d61f9079,libunicode_ident-2c03498a52740a2d}.rlib" "<sysroot>/lib/rustlib/
x86_64-unknown-linux-gnu/lib/{libproc_macro-*,librustc_literal_escaper-*,libstd-*,libpanic_unwind-*,libobject-*,libmemchr-*,libaddr2line-*,libgimli-*,libcfg_if-*,librustc_demangle-*,libstd_detect-*,libhashbrown-*,librustc_std_workspace_allo
c-*,libminiz_oxide-*,libadler2-*,libunwind-*,liblibc-*,librustc_std_workspace_core-*,liballoc-*,libcore-*,libcompiler_builtins-*}.rlib" "-Wl,-Bdynamic" "-lsqlite3" "-lgcc_s" "-lutil" "-lrt" "-lpthread" "-lm" "-ldl" "-lc" "-L" "/build/source
/target/release/deps/rustcVqFsFg/raw-dylibs" "-Wl,--eh-frame-hdr" "-Wl,-z,noexecstack" "-L" "/nix/store/w1p6wgs7bqv5kdhm6q3z15k189hq1ivy-sqlite-riscv64-unknown-linux-gnu-3.54.0/lib" "-L" "<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib"
"-o" "/build/source/target/release/deps/libsqlx_macros-21f5e83a98293e0a.so" "-Wl,--gc-sections" "-shared" "-Wl,-z,relro,-z,now" "-nodefaultlibs"
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: /nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: skipping incompatible /nix/store/w1p6wgs7bqv5kdhm6q3z15k189hq1ivy-sqlite-riscv64-unknown-linux-gnu-3.54.0/lib/libsqlite3.so when searching for -lsqlite3
          /nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: skipping incompatible /nix/store/w1p6wgs7bqv5kdhm6q3z15k189hq1ivy-sqlite-riscv64-unknown-linux-gnu-3.54.0/lib/libsqlite3.a when searching for -lsqlite3
          /nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: cannot find -lsqlite3: No such file or directory
          /nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: skipping incompatible /nix/store/w1p6wgs7bqv5kdhm6q3z15k189hq1ivy-sqlite-riscv64-unknown-linux-gnu-3.54.0/lib/libsqlite3.so when searching for -lsqlite3
          collect2: error: ld returned 1 exit status


error: could not compile `sqlx-macros` (lib) due to 1 previous error
```
## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [X] x86_64-linux (pkgs.hydra-builder)
  - [X] x86_64-linux (pkgsCross.riscv64.hydra-builder)
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/592138
base-commit: 893783e5337cebd99e42d02b198a99e98ccc51e9
