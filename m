From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vimPlugins.(avante-nvim,blink-cmp,codesnap-nvim,fff-nvim) (darwin)
Date: Sun, 23 Nov 2025 03:09:36 +0000
Message-ID: <464168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464168
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Build blink-cmp on darwin

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
nix build .#vimPlugins.blink-cmp --system x86_64-linux
these 8 paths will be fetched (11.85 MiB download, 47.36 MiB unpacked):
  /nix/store/74g3y6j27wv6qsrpkdd0cg1hy2qjmfkf-blink-fuzzy-lib-1.8.0
  /nix/store/xm08aqdd7pxcdhm0ak6aqb1v7hw5q6ri-gcc-14.3.0-lib
  /nix/store/shs2lyjm5yv7fmg4pwyvrlv9zr4macmv-gcc-14.3.0-libgcc
  /nix/store/xx7cm72qy2c0643cm1ipngd87aqwkcdp-glibc-2.40-66
  /nix/store/hxcmad417fd8ql9ylx96xpak7da06yiv-libidn2-2.3.8
  /nix/store/3rkccxj7vi0p2a0d48c4a4z2vv2cni88-libunistring-1.4.1
  /nix/store/45l2zc69c3lb8j29vqijgyi2a1h1arcc-vimplugin-blink.cmp-1.8.0
  /nix/store/2a3izq4hffdd9r9gb2w6q2ibdc86kss6-xgcc-14.3.0-libgcc
copying path '/nix/store/shs2lyjm5yv7fmg4pwyvrlv9zr4macmv-gcc-14.3.0-libgcc' from 'https://cache.nixos.org'...
copying path '/nix/store/2a3izq4hffdd9r9gb2w6q2ibdc86kss6-xgcc-14.3.0-libgcc' from 'https://cache.nixos.org'...
copying path '/nix/store/3rkccxj7vi0p2a0d48c4a4z2vv2cni88-libunistring-1.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/hxcmad417fd8ql9ylx96xpak7da06yiv-libidn2-2.3.8' from 'https://cache.nixos.org'...
copying path '/nix/store/xx7cm72qy2c0643cm1ipngd87aqwkcdp-glibc-2.40-66' from 'https://cache.nixos.org'...
copying path '/nix/store/xm08aqdd7pxcdhm0ak6aqb1v7hw5q6ri-gcc-14.3.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/74g3y6j27wv6qsrpkdd0cg1hy2qjmfkf-blink-fuzzy-lib-1.8.0' from 'https://cache.nixos.org'...
copying path '/nix/store/45l2zc69c3lb8j29vqijgyi2a1h1arcc-vimplugin-blink.cmp-1.8.0' from 'https://cache.nixos.org'...
╭─    ~/github/nixpkgs   master ≡  ~1  38 ................................................................................................................................ 19.073s   ✔  08:44:08 PM 
╰─ nix build .#vimPlugins.blink-cmp
these 2 derivations will be built:
  /nix/store/jksxiwwx09ixmx2r1ak2h2kmqydmaryd-blink-fuzzy-lib-1.8.0.drv
  /nix/store/5k8nqp7ys6jlgxpw01c2830wfi360pp0-vimplugin-blink.cmp-1.8.0.drv
building '/nix/store/jksxiwwx09ixmx2r1ak2h2kmqydmaryd-blink-fuzzy-lib-1.8.0.drv'...
blink-fuzzy-lib> Running phase: unpackPhase
blink-fuzzy-lib> unpacking source archive /nix/store/ds2kyc2zdrgz6gf60rniwlh8bgsphf46-source
blink-fuzzy-lib> source root is source
blink-fuzzy-lib> Executing cargoSetupPostUnpackHook
blink-fuzzy-lib> Finished cargoSetupPostUnpackHook
blink-fuzzy-lib> Running phase: patchPhase
blink-fuzzy-lib> Executing cargoSetupPostPatchHook
blink-fuzzy-lib> Validating consistency between /nix/var/nix/builds/nix-25873-2327736761/source/Cargo.lock and /nix/var/nix/builds/nix-25873-2327736761/blink-fuzzy-lib-1.8.0-vendor/Cargo.lock
blink-fuzzy-lib> Finished cargoSetupPostPatchHook
blink-fuzzy-lib> Running phase: updateAutotoolsGnuConfigScriptsPhase
blink-fuzzy-lib> Running phase: configurePhase
blink-fuzzy-lib> Running phase: buildPhase
blink-fuzzy-lib> Executing cargoBuildHook
blink-fuzzy-lib> cargoBuildHook flags: -j 16 --target aarch64-apple-darwin --offline --profile release
blink-fuzzy-lib>    Compiling proc-macro2 v1.0.95
blink-fuzzy-lib>    Compiling unicode-ident v1.0.18
blink-fuzzy-lib>    Compiling autocfg v1.5.0
blink-fuzzy-lib>    Compiling shlex v1.3.0
blink-fuzzy-lib>    Compiling crossbeam-utils v0.8.21
blink-fuzzy-lib>    Compiling target-features v0.1.6
blink-fuzzy-lib>    Compiling libc v0.2.174
blink-fuzzy-lib>    Compiling memchr v2.7.5
blink-fuzzy-lib>    Compiling cfg-if v1.0.1
blink-fuzzy-lib>    Compiling pkg-config v0.3.32
blink-fuzzy-lib>    Compiling parking_lot_core v0.9.11
blink-fuzzy-lib>    Compiling rayon-core v1.12.1
blink-fuzzy-lib>    Compiling either v1.15.0
blink-fuzzy-lib>    Compiling rustversion v1.0.21
blink-fuzzy-lib>    Compiling smallvec v1.15.1
blink-fuzzy-lib>    Compiling scopeguard v1.2.0
blink-fuzzy-lib>    Compiling thiserror v2.0.16
blink-fuzzy-lib>    Compiling cc v1.2.27
blink-fuzzy-lib>    Compiling regex-syntax v0.8.5
blink-fuzzy-lib>    Compiling virtue v0.0.18
blink-fuzzy-lib>    Compiling arrayref v0.3.9
blink-fuzzy-lib>    Compiling blink-cmp-fuzzy v0.1.0 (/nix/var/nix/builds/nix-25873-2327736761/source)
blink-fuzzy-lib>    Compiling constant_time_eq v0.3.1
blink-fuzzy-lib>    Compiling lock_api v0.4.13
blink-fuzzy-lib>    Compiling num-traits v0.2.19
blink-fuzzy-lib>    Compiling aho-corasick v1.1.3
blink-fuzzy-lib>    Compiling bstr v1.12.0
blink-fuzzy-lib>    Compiling rustc-hash v2.1.1
blink-fuzzy-lib>    Compiling unty v0.0.4
blink-fuzzy-lib>    Compiling arrayvec v0.7.6
blink-fuzzy-lib>    Compiling bincode_derive v2.0.1
blink-fuzzy-lib>    Compiling crossbeam-epoch v0.9.18
blink-fuzzy-lib>    Compiling quote v1.0.40
blink-fuzzy-lib>    Compiling parking_lot v0.12.4
blink-fuzzy-lib>    Compiling crossbeam-deque v0.8.6
blink-fuzzy-lib>    Compiling mlua-sys v0.8.3
blink-fuzzy-lib>    Compiling blake3 v1.8.2
blink-fuzzy-lib>    Compiling syn v2.0.104
blink-fuzzy-lib>    Compiling bincode v2.0.1
blink-fuzzy-lib>    Compiling rayon v1.10.0
blink-fuzzy-lib>    Compiling regex-automata v0.4.9
blink-fuzzy-lib>    Compiling regex v1.11.2
blink-fuzzy-lib>    Compiling multiversion-macros v0.8.0
blink-fuzzy-lib>    Compiling mlua_derive v0.11.0
blink-fuzzy-lib>    Compiling thiserror-impl v2.0.16
blink-fuzzy-lib>    Compiling mlua v0.11.3
blink-fuzzy-lib>    Compiling multiversion v0.8.0
blink-fuzzy-lib>    Compiling frizbee v0.6.0
blink-fuzzy-lib> error: linking with `/nix/store/qk20nysrc2170f1mal5k6r0axqn6jmfj-clang-wrapper-21.1.2/bin/cc` failed: exit status: 1
blink-fuzzy-lib>   |
blink-fuzzy-lib>   = note:  "/nix/store/qk20nysrc2170f1mal5k6r0axqn6jmfj-clang-wrapper-21.1.2/bin/cc" "-Wl,-exported_symbols_list" "-Wl,/nix/var/nix/builds/nix-25873-2327736761/rustcPIgC01/list" "/nix/var/nix/builds/nix-25873-2327736761/rustcPIgC01/symbols.o" "<17 object files omitted>" "/nix/var/nix/builds/nix-25873-2327736761/source/target/aarch64-apple-darwin/release/deps/{libthiserror-b738abee72c83d12,libfrizbee-23ea978050134630,libmultiversion-6af94061c9152d53,libtarget_features-e8e2046d0abaf454,librayon-de81d92cb621d43c,librayon_core-916495ac1f04043d,libcrossbeam_deque-b9fab1f959ad3116,libcrossbeam_epoch-3cdb98a8b76e37b3,libcrossbeam_utils-b7608e9e80893ae7,libblake3-26e162dd3e31fd5a,libconstant_time_eq-b16732ba9205a5e5,libarrayvec-b5c64b45cc1f6676,libarrayref-a947b094b6c5de56,libbincode-59d5c7bf7538e10a,libunty-b53b857182913231,libregex-ee0365932070cba2,libregex_automata-47fb691613e8aa33,libaho_corasick-719dde0564dba6ca,libregex_syntax-e51c7226c5cabb63,libmlua-2d48081cedd4d72e,libeither-b01950187e6bf405,librustc_hash-0c2b1b2ae46ffe93,libparking_lot-7611347e0f5c441d,libparking_lot_core-d1ded351b1893c6d,liblibc-d9bb942039a0b73e,libcfg_if-ccd6a5e7d892a271,libsmallvec-015917b1cb9f7a4d,liblock_api-19ee39c61f5b07ce,libscopeguard-b898ef3817719b01,libmlua_sys-a5adec349e798972,libnum_traits-51a4ff9c17a079d7,libbstr-3d800ecd334e90d5,libmemchr-3c3b0c78e64dff05}.rlib" "<sysroot>/lib/rustlib/aarch64-apple-darwin/lib/{libstd-*,libpanic_unwind-*,libobject-*,libmemchr-*,libaddr2line-*,libgimli-*,libcfg_if-*,librustc_demangle-*,libstd_detect-*,libhashbrown-*,librustc_std_workspace_alloc-*,libminiz_oxide-*,libadler2-*,libunwind-*,liblibc-*,librustc_std_workspace_core-*,liballoc-*,libcore-*,libcompiler_builtins-*}.rlib" "-liconv" "-lSystem" "-lc" "-lm" "-arch" "arm64" "-mmacosx-version-min=14.0.0" "-L" "/nix/var/nix/builds/nix-25873-2327736761/source/target/aarch64-apple-darwin/release/build/blake3-ccad881adc3d8dfc/out" "-o" "/nix/var/nix/builds/nix-25873-2327736761/source/target/aarch64-apple-darwin/release/deps/libblink_cmp_fuzzy.dylib" "-Wl,-dead_strip" "-dynamiclib" "-nodefaultlibs" "/nix/var/nix/builds/nix-25873-2327736761/source/target/aarch64-apple-darwin/release/deps/blink_cmp_fuzzy_audit_data.o" "-Wl,-u,_AUDITABLE_VERSION_INFO"
blink-fuzzy-lib>   = note: some arguments are omitted. use `--verbose` to show all linker arguments
blink-fuzzy-lib>   = note: Undefined symbols for architecture arm64:
blink-fuzzy-lib>             "_luaL_callmeta", referenced from:
blink-fuzzy-lib>                 mlua_sys::lua51::compat::luaL_tolstring::h17b5740a41964916 in libmlua_sys-a5adec349e798972.rlib(mlua_sys-a5adec349e798972.mlua_sys.3b5d2894851c5a69-cgu.0.rcgu.o)
blink-fuzzy-lib>             "_luaL_error", referenced from:
blink-fuzzy-lib>                 mlua::util::error::init_error_registry::error_tostring::h6d66e417f97a91e3 in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>                 mlua::util::error::init_error_registry::destructed_error::h3c55acdc8f2696d5 in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>                 mlua::util::error::init_error_registry::do_call::hcfc2224ece7e742e in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>                 mlua::util::error::init_error_registry::do_call::hefaa9a46625cdd7d in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::do_call::h025f69ea2463ee8e (.llvm.12195235548980861070) in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::do_call::h2ce6bb75ceb0d89d (.llvm.12195235548980861070) in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::do_call::h7d74579b62e9315d (.llvm.12195235548980861070) in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>                 ...
blink-fuzzy-lib>             "_luaL_getmetafield", referenced from:
blink-fuzzy-lib>                 mlua_sys::lua51::compat::luaL_tolstring::h17b5740a41964916 in libmlua_sys-a5adec349e798972.rlib(mlua_sys-a5adec349e798972.mlua_sys.3b5d2894851c5a69-cgu.0.rcgu.o)
blink-fuzzy-lib>             "_luaL_ref", referenced from:
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::do_call::he42961e34892fc9a (.llvm.12195235548980861070) in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>             "_lua_checkstack", referenced from:
blink-fuzzy-lib>                 mlua::state::raw::RawLua::create_string::h0dc2498ecde1ebfe in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.04.rcgu.o
blink-fuzzy-lib>                 mlua::state::raw::RawLua::create_sequence_from::h052551609c0b2df4 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.04.rcgu.o
blink-fuzzy-lib>                 mlua::state::raw::RawLua::create_sequence_from::h0eb4955514565636 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.04.rcgu.o
blink-fuzzy-lib>                 mlua::state::raw::RawLua::create_sequence_from::h644b2052f7d23aee in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.04.rcgu.o
blink-fuzzy-lib>                 mlua::state::raw::RawLua::create_sequence_from::h7789069b08b4a804 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.04.rcgu.o
blink-fuzzy-lib>                 mlua::state::raw::RawLua::create_sequence_from::ha45938fd5908f5b4 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.04.rcgu.o
blink-fuzzy-lib>                 mlua::state::raw::RawLua::create_sequence_from::hf7655908d383840c in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.04.rcgu.o
blink-fuzzy-lib>                 ...
blink-fuzzy-lib>             "_lua_close", referenced from:
blink-fuzzy-lib>                 core::ptr::drop_in_place$LT$alloc..rc..RcInner$LT$mlua..types..sync..inner..ReentrantMutex$LT$mlua..state..raw..RawLua$GT$$GT$$GT$::h64aab857b571b4fe in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.01.rcgu.o)
blink-fuzzy-lib>                 alloc::rc::Rc$LT$T$C$A$GT$::drop_slow::h7762ac0e5e5be569 in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.06.rcgu.o)
blink-fuzzy-lib>             "_lua_concat", referenced from:
blink-fuzzy-lib>                 mlua_sys::lua51::compat::luaL_traceback::h7bd7ea39b0269469 in libmlua_sys-a5adec349e798972.rlib(mlua_sys-a5adec349e798972.mlua_sys.3b5d2894851c5a69-cgu.0.rcgu.o)
blink-fuzzy-lib>                 mlua_sys::lua51::compat::compat53_findfield::hf8be3fd7fb5f362d in libmlua_sys-a5adec349e798972.rlib(mlua_sys-a5adec349e798972.mlua_sys.3b5d2894851c5a69-cgu.0.rcgu.o)
blink-fuzzy-lib>             "_lua_createtable", referenced from:
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::do_call::h9c484615db9d1655 (.llvm.13633787418201804418) in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.03.rcgu.o
blink-fuzzy-lib>                 mlua::state::raw::RawLua::create_sequence_from::h052551609c0b2df4 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.04.rcgu.o
blink-fuzzy-lib>                 mlua::state::raw::RawLua::create_sequence_from::h0eb4955514565636 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.04.rcgu.o
blink-fuzzy-lib>                 mlua::state::raw::RawLua::create_sequence_from::h644b2052f7d23aee in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.04.rcgu.o
blink-fuzzy-lib>                 mlua::state::raw::RawLua::create_sequence_from::h7789069b08b4a804 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.04.rcgu.o
blink-fuzzy-lib>                 mlua::state::raw::RawLua::create_sequence_from::ha45938fd5908f5b4 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.04.rcgu.o
blink-fuzzy-lib>                 mlua::state::raw::RawLua::create_sequence_from::hf7655908d383840c in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.04.rcgu.o
blink-fuzzy-lib>                 ...
blink-fuzzy-lib>             "_lua_error", referenced from:
blink-fuzzy-lib>                 mlua::state::util::callback_error_ext::hfcede7c33c09ea4a in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.04.rcgu.o
blink-fuzzy-lib>                 mlua::util::error::init_error_registry::error_tostring::h6d66e417f97a91e3 in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>                 mlua::util::error::init_error_registry::destructed_error::h3c55acdc8f2696d5 in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>                 mlua::state::util::callback_error_ext::h67811440c6ddb568 in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.11.rcgu.o)
blink-fuzzy-lib>             "_lua_gc", referenced from:
blink-fuzzy-lib>                 mlua::state::Lua::gc_collect::do_call::h661d3d3fa0ea1e46 (.llvm.6283957326275048674) in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.13.rcgu.o)
blink-fuzzy-lib>             "_lua_getallocf", referenced from:
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::h02349fe3935d7a23 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.03.rcgu.o
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::h3ba45f2d70049a7d in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.03.rcgu.o
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::he9a409c3b74406cc in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.03.rcgu.o
blink-fuzzy-lib>                 mlua::state::raw::RawLua::create_string::h0dc2498ecde1ebfe in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.04.rcgu.o
blink-fuzzy-lib>                 mlua::state::raw::RawLua::create_sequence_from::h052551609c0b2df4 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.04.rcgu.o
blink-fuzzy-lib>                 mlua::state::raw::RawLua::create_sequence_from::h0eb4955514565636 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.04.rcgu.o
blink-fuzzy-lib>                 mlua::state::raw::RawLua::create_sequence_from::h644b2052f7d23aee in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.04.rcgu.o
blink-fuzzy-lib>                 ...
blink-fuzzy-lib>             "_lua_getinfo", referenced from:
blink-fuzzy-lib>                 mlua_sys::lua51::compat::luaL_traceback::h7bd7ea39b0269469 in libmlua_sys-a5adec349e798972.rlib(mlua_sys-a5adec349e798972.mlua_sys.3b5d2894851c5a69-cgu.0.rcgu.o)
blink-fuzzy-lib>             "_lua_getmetatable", referenced from:
blink-fuzzy-lib>                 mlua::table::Table::has_metatable::h73a0bd332fbfa926 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.05.rcgu.o
blink-fuzzy-lib>                 mlua::util::userdata::get_internal_userdata::h04a8a454b5e5a769 in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.11.rcgu.o)
blink-fuzzy-lib>             "_lua_getstack", referenced from:
blink-fuzzy-lib>                 mlua_sys::lua51::compat::luaL_traceback::h7bd7ea39b0269469 in libmlua_sys-a5adec349e798972.rlib(mlua_sys-a5adec349e798972.mlua_sys.3b5d2894851c5a69-cgu.0.rcgu.o)
blink-fuzzy-lib>             "_lua_gettable", referenced from:
blink-fuzzy-lib>                 mlua::table::Table::get_protected::do_call::hb0aa0cd6183b4d3a in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.02.rcgu.o)
blink-fuzzy-lib>             "_lua_gettop", referenced from:
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::h02349fe3935d7a23 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.03.rcgu.o
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::h3ba45f2d70049a7d in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.03.rcgu.o
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::he9a409c3b74406cc in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.03.rcgu.o
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::do_call::h0222a47166145cab (.llvm.13633787418201804418) in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.03.rcgu.o
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::do_call::h9c484615db9d1655 (.llvm.13633787418201804418) in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.03.rcgu.o
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::do_call::hfcddc53e74231224 (.llvm.13633787418201804418) in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.03.rcgu.o
blink-fuzzy-lib>                 mlua::state::raw::RawLua::create_string::h0dc2498ecde1ebfe in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.04.rcgu.o
blink-fuzzy-lib>                 ...
blink-fuzzy-lib>             "_lua_insert", referenced from:
blink-fuzzy-lib>                 mlua::util::error::init_error_registry::do_call::hcfc2224ece7e742e in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>                 mlua::util::error::init_error_registry::do_call::hefaa9a46625cdd7d in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::do_call::h025f69ea2463ee8e (.llvm.12195235548980861070) in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::do_call::h2ce6bb75ceb0d89d (.llvm.12195235548980861070) in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::do_call::h7d74579b62e9315d (.llvm.12195235548980861070) in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::do_call::h89ec05c907e8fa15 (.llvm.12195235548980861070) in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::do_call::hb1603221a38dbe52 (.llvm.12195235548980861070) in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>                 ...
blink-fuzzy-lib>             "_lua_isnumber", referenced from:
blink-fuzzy-lib>                 mlua::conversion::_$LT$impl$u20$mlua..traits..FromLua$u20$for$u20$i32$GT$::from_stack::h1253e032a762aa83 in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.03.rcgu.o)
blink-fuzzy-lib>                 mlua::conversion::_$LT$impl$u20$mlua..traits..FromLua$u20$for$u20$u16$GT$::from_stack::h2fad6c5142404c5f in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.03.rcgu.o)
blink-fuzzy-lib>                 mlua::conversion::_$LT$impl$u20$mlua..traits..FromLua$u20$for$u20$u32$GT$::from_stack::h4d4534a5502cec1f in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.03.rcgu.o)
blink-fuzzy-lib>                 mlua::conversion::_$LT$impl$u20$mlua..traits..FromLua$u20$for$u20$usize$GT$::from_stack::h6859f0bf653f94a4 in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.03.rcgu.o)
blink-fuzzy-lib>                 mlua::util::to_string::h8d4e8ade92be2d27 in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.07.rcgu.o)
blink-fuzzy-lib>                 mlua::state::Lua::coerce_number::hd6317031c484366f in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.13.rcgu.o)
blink-fuzzy-lib>                 mlua::state::Lua::coerce_integer::h6ca5369b946e4675 in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.13.rcgu.o)
blink-fuzzy-lib>                 ...
blink-fuzzy-lib>             "_lua_isstring", referenced from:
blink-fuzzy-lib>                 mlua_sys::lua51::compat::luaL_tolstring::h17b5740a41964916 in libmlua_sys-a5adec349e798972.rlib(mlua_sys-a5adec349e798972.mlua_sys.3b5d2894851c5a69-cgu.0.rcgu.o)
blink-fuzzy-lib>             "_lua_newthread", referenced from:
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::do_call::he42961e34892fc9a (.llvm.12195235548980861070) in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>             "_lua_newuserdata", referenced from:
blink-fuzzy-lib>                 mlua::util::error::WrappedFailure::new_userdata::h2e769d18cc48acf5 in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>                 mlua::util::error::init_error_registry::error_tostring::h6d66e417f97a91e3 in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>                 mlua::util::error::init_error_registry::destructed_error::h3c55acdc8f2696d5 in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::do_call::h50a7b1a464a9f770 in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::do_call::h8959726829ea1c1d (.llvm.12195235548980861070) in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::do_call::hb4daa2977b969b34 (.llvm.12195235548980861070) in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::do_call::hc9d8baa5f1a04834 (.llvm.12195235548980861070) in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>                 ...
blink-fuzzy-lib>             "_lua_next", referenced from:
blink-fuzzy-lib>                 mlua_sys::lua51::compat::compat53_findfield::hf8be3fd7fb5f362d in libmlua_sys-a5adec349e798972.rlib(mlua_sys-a5adec349e798972.mlua_sys.3b5d2894851c5a69-cgu.0.rcgu.o)
blink-fuzzy-lib>             "_lua_pcall", referenced from:
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::h02349fe3935d7a23 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.03.rcgu.o
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::h3ba45f2d70049a7d in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.03.rcgu.o
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::he9a409c3b74406cc in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.03.rcgu.o
blink-fuzzy-lib>                 mlua::util::error::protect_lua_call::h472564b835d19b3a in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::h0b2527685c9eadd8 in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::h38fb335bdb61e117 in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::h3cd6694a3c5b1797 in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>                 ...
blink-fuzzy-lib>             "_lua_pushboolean", referenced from:
blink-fuzzy-lib>                 mlua::state::raw::RawLua::create_sequence_from::h644b2052f7d23aee in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.04.rcgu.o
blink-fuzzy-lib>                 core::ops::function::FnOnce::call_once$u7b$$u7b$vtable.shim$u7d$$u7d$::h4169577a3ca3adca (.llvm.8097749447419422806) in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.08.rcgu.o
blink-fuzzy-lib>                 core::ops::function::FnOnce::call_once$u7b$$u7b$vtable.shim$u7d$$u7d$::hc8e77491ffcc654c (.llvm.8097749447419422806) in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.08.rcgu.o
blink-fuzzy-lib>                 core::ops::function::FnOnce::call_once$u7b$$u7b$vtable.shim$u7d$$u7d$::hf07b199ad53e2d29 (.llvm.8097749447419422806) in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.08.rcgu.o
blink-fuzzy-lib>                 mlua::state::Lua::create_function::_$u7b$$u7b$closure$u7d$$u7d$::h15f5ed4ebc8ff96c (.llvm.8097749447419422806) in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.08.rcgu.o
blink-fuzzy-lib>                 mlua::state::Lua::create_function::_$u7b$$u7b$closure$u7d$$u7d$::h86d25df6de4254d9 (.llvm.8097749447419422806) in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.08.rcgu.o
blink-fuzzy-lib>                 mlua::state::Lua::create_function::_$u7b$$u7b$closure$u7d$$u7d$::ha9449e58d52ccb7f (.llvm.8097749447419422806) in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.08.rcgu.o
blink-fuzzy-lib>                 ...
blink-fuzzy-lib>             "_lua_pushcclosure", referenced from:
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::h02349fe3935d7a23 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.03.rcgu.o
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::h3ba45f2d70049a7d in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.03.rcgu.o
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::he9a409c3b74406cc in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.03.rcgu.o
blink-fuzzy-lib>                 core::ops::function::FnOnce::call_once::h9c3114af3d39f82d in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>                 mlua::util::error::protect_lua_call::h472564b835d19b3a in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>                 mlua::util::error::init_error_registry::hb0cf6a0b504bda77 in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::h0b2527685c9eadd8 in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>                 ...
blink-fuzzy-lib>             "_lua_pushfstring", referenced from:
blink-fuzzy-lib>                 mlua_sys::lua51::compat::luaL_tolstring::h17b5740a41964916 in libmlua_sys-a5adec349e798972.rlib(mlua_sys-a5adec349e798972.mlua_sys.3b5d2894851c5a69-cgu.0.rcgu.o)
blink-fuzzy-lib>                 mlua_sys::lua51::compat::luaL_traceback::h7bd7ea39b0269469 in libmlua_sys-a5adec349e798972.rlib(mlua_sys-a5adec349e798972.mlua_sys.3b5d2894851c5a69-cgu.0.rcgu.o)
blink-fuzzy-lib>             "_lua_pushinteger", referenced from:
blink-fuzzy-lib>                 mlua::state::raw::RawLua::create_sequence_from::h052551609c0b2df4 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.04.rcgu.o
blink-fuzzy-lib>                 mlua::state::raw::RawLua::create_sequence_from::h0eb4955514565636 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.04.rcgu.o
blink-fuzzy-lib>                 mlua::state::raw::RawLua::create_sequence_from::h7789069b08b4a804 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.04.rcgu.o
blink-fuzzy-lib>                 mlua::state::raw::RawLua::create_sequence_from::ha45938fd5908f5b4 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.04.rcgu.o
blink-fuzzy-lib>                 mlua::state::Lua::create_function::_$u7b$$u7b$closure$u7d$$u7d$::h6735d43aac518eb6 (.llvm.8097749447419422806) in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.08.rcgu.o
blink-fuzzy-lib>                 mlua::state::Lua::create_function::_$u7b$$u7b$closure$u7d$$u7d$::h8492d22836f3ba0c (.llvm.8097749447419422806) in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.08.rcgu.o
blink-fuzzy-lib>                 mlua::state::raw::RawLua::push_value::hb334d464b6ba6d88 in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.01.rcgu.o)
blink-fuzzy-lib>                 ...
blink-fuzzy-lib>             "_lua_pushlightuserdata", referenced from:
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::h02349fe3935d7a23 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.03.rcgu.o
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::h3ba45f2d70049a7d in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.03.rcgu.o
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::he9a409c3b74406cc in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.03.rcgu.o
blink-fuzzy-lib>                 mlua::state::util::callback_error_ext::hfcede7c33c09ea4a in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.04.rcgu.o
blink-fuzzy-lib>                 mlua::util::error::WrappedFailure::new_userdata::h2e769d18cc48acf5 in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>                 mlua::util::error::init_error_registry::error_tostring::h6d66e417f97a91e3 in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>                 mlua::util::error::init_error_registry::destructed_error::h3c55acdc8f2696d5 in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>                 ...
blink-fuzzy-lib>             "_lua_pushlstring", referenced from:
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::do_call::hfcddc53e74231224 (.llvm.13633787418201804418) in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.03.rcgu.o
blink-fuzzy-lib>                 mlua::state::raw::RawLua::create_string::h0dc2498ecde1ebfe in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.04.rcgu.o
blink-fuzzy-lib>                 mlua::state::raw::RawLua::create_sequence_from::hf7655908d383840c in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.04.rcgu.o
blink-fuzzy-lib>                 mlua::conversion::_$LT$impl$u20$mlua..traits..IntoLua$u20$for$u20$$RF$str$GT$::push_into_stack::h98a36c91ecb6ae5e in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.05.rcgu.o
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::do_call::h4bec38bb6f1b778b (.llvm.12195235548980861070) in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::do_call::h4d7ba1e41d1061ff (.llvm.12195235548980861070) in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>             "_lua_pushnil", referenced from:
blink-fuzzy-lib>                 mlua::state::raw::RawLua::push_value::hb334d464b6ba6d88 in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.01.rcgu.o)
blink-fuzzy-lib>                 mlua::state::util::callback_error_ext::PreallocatedFailure::use::h7da35dee25ec36f2 in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.11.rcgu.o)
blink-fuzzy-lib>                 _$LT$mlua..types..value_ref..ValueRef$u20$as$u20$core..ops..drop..Drop$GT$::drop::hfa9bb02a3c488416 in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.05.rcgu.o)
blink-fuzzy-lib>                 mlua_sys::lua51::compat::compat53_findfield::hf8be3fd7fb5f362d in libmlua_sys-a5adec349e798972.rlib(mlua_sys-a5adec349e798972.mlua_sys.3b5d2894851c5a69-cgu.0.rcgu.o)
blink-fuzzy-lib>             "_lua_pushnumber", referenced from:
blink-fuzzy-lib>                 mlua::state::raw::RawLua::create_sequence_from::h0eb4955514565636 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.04.rcgu.o
blink-fuzzy-lib>                 mlua::state::Lua::create_function::_$u7b$$u7b$closure$u7d$$u7d$::h6735d43aac518eb6 (.llvm.8097749447419422806) in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.08.rcgu.o
blink-fuzzy-lib>                 mlua::state::Lua::create_function::_$u7b$$u7b$closure$u7d$$u7d$::h8492d22836f3ba0c (.llvm.8097749447419422806) in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.08.rcgu.o
blink-fuzzy-lib>                 mlua::state::raw::RawLua::push_value::hb334d464b6ba6d88 in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.01.rcgu.o)
blink-fuzzy-lib>             "_lua_pushstring", referenced from:
blink-fuzzy-lib>                 core::ops::function::FnOnce::call_once::h9c3114af3d39f82d in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>                 mlua_sys::lua51::compat::luaL_tolstring::h17b5740a41964916 in libmlua_sys-a5adec349e798972.rlib(mlua_sys-a5adec349e798972.mlua_sys.3b5d2894851c5a69-cgu.0.rcgu.o)
blink-fuzzy-lib>                 mlua_sys::lua51::compat::luaL_traceback::h7bd7ea39b0269469 in libmlua_sys-a5adec349e798972.rlib(mlua_sys-a5adec349e798972.mlua_sys.3b5d2894851c5a69-cgu.0.rcgu.o)
blink-fuzzy-lib>                 mlua_sys::lua51::compat::compat53_findfield::hf8be3fd7fb5f362d in libmlua_sys-a5adec349e798972.rlib(mlua_sys-a5adec349e798972.mlua_sys.3b5d2894851c5a69-cgu.0.rcgu.o)
blink-fuzzy-lib>             "_lua_pushthread", referenced from:
blink-fuzzy-lib>                 mlua::state::raw::RawLua::init_from_ptr::hb6fbb5e2d783652b in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.01.rcgu.o)
blink-fuzzy-lib>             "_lua_pushvalue", referenced from:
blink-fuzzy-lib>                 mlua::table::Table::get::h612ec8f1f59ffda4 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.05.rcgu.o
blink-fuzzy-lib>                 mlua::table::Table::get::h617ef3062be924b2 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.05.rcgu.o
blink-fuzzy-lib>                 mlua::table::Table::get::h720dbdc9a6cb3d08 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.05.rcgu.o
blink-fuzzy-lib>                 mlua::table::Table::get::h9b312c6f78bd0cb4 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.05.rcgu.o
blink-fuzzy-lib>                 mlua::table::Table::set::h8d1ba519104d7986 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.05.rcgu.o
blink-fuzzy-lib>                 _$LT$blink_cmp_fuzzy..lsp_item..LspItem$u20$as$u20$mlua..traits..FromLua$GT$::from_lua::h0a55f6ee56718140 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.05.rcgu.o
blink-fuzzy-lib>                 _$LT$blink_cmp_fuzzy..fuzzy..FuzzyOptions$u20$as$u20$mlua..traits..FromLua$GT$::from_lua::haca3437a087c72c4 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.05.rcgu.o
blink-fuzzy-lib>                 ...
blink-fuzzy-lib>             "_lua_rawequal", referenced from:
blink-fuzzy-lib>                 mlua_sys::lua51::compat::compat53_findfield::hf8be3fd7fb5f362d in libmlua_sys-a5adec349e798972.rlib(mlua_sys-a5adec349e798972.mlua_sys.3b5d2894851c5a69-cgu.0.rcgu.o)
blink-fuzzy-lib>             "_lua_rawget", referenced from:
blink-fuzzy-lib>                 mlua::state::util::callback_error_ext::hfcede7c33c09ea4a in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.04.rcgu.o
blink-fuzzy-lib>                 mlua::table::Table::get::h612ec8f1f59ffda4 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.05.rcgu.o
blink-fuzzy-lib>                 mlua::table::Table::get::h617ef3062be924b2 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.05.rcgu.o
blink-fuzzy-lib>                 mlua::table::Table::get::h720dbdc9a6cb3d08 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.05.rcgu.o
blink-fuzzy-lib>                 mlua::table::Table::get::h9b312c6f78bd0cb4 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.05.rcgu.o
blink-fuzzy-lib>                 _$LT$blink_cmp_fuzzy..lsp_item..LspItem$u20$as$u20$mlua..traits..FromLua$GT$::from_lua::h0a55f6ee56718140 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.05.rcgu.o
blink-fuzzy-lib>                 _$LT$blink_cmp_fuzzy..fuzzy..FuzzyOptions$u20$as$u20$mlua..traits..FromLua$GT$::from_lua::haca3437a087c72c4 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.05.rcgu.o
blink-fuzzy-lib>                 ...
blink-fuzzy-lib>             "_lua_rawgeti", referenced from:
blink-fuzzy-lib>                 _$LT$mlua..table..TableSequence$LT$V$GT$$u20$as$u20$core..iter..traits..iterator..Iterator$GT$::next::h529e8c944d831d14 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.05.rcgu.o
blink-fuzzy-lib>                 _$LT$mlua..table..TableSequence$LT$V$GT$$u20$as$u20$core..iter..traits..iterator..Iterator$GT$::next::hf2054c06adf225bc in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.05.rcgu.o
blink-fuzzy-lib>                 _$LT$mlua..table..TableSequence$LT$V$GT$$u20$as$u20$core..iter..traits..iterator..Iterator$GT$::next::hf6413aa3cdfb7939 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.05.rcgu.o
blink-fuzzy-lib>             "_lua_rawset", referenced from:
blink-fuzzy-lib>                 mlua::table::Table::set::h8d1ba519104d7986 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.05.rcgu.o
blink-fuzzy-lib>                 mlua::util::error::init_error_registry::do_call::hcfc2224ece7e742e in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>                 mlua::util::error::init_error_registry::do_call::hefaa9a46625cdd7d in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::do_call::h025f69ea2463ee8e (.llvm.12195235548980861070) in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::do_call::h2ce6bb75ceb0d89d (.llvm.12195235548980861070) in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::do_call::h4d7ba1e41d1061ff (.llvm.12195235548980861070) in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::do_call::h7d74579b62e9315d (.llvm.12195235548980861070) in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>                 ...
blink-fuzzy-lib>             "_lua_rawseti", referenced from:
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::do_call::h0222a47166145cab (.llvm.13633787418201804418) in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.03.rcgu.o
blink-fuzzy-lib>                 mlua::state::raw::RawLua::create_sequence_from::h052551609c0b2df4 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.04.rcgu.o
blink-fuzzy-lib>                 mlua::state::raw::RawLua::create_sequence_from::h0eb4955514565636 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.04.rcgu.o
blink-fuzzy-lib>                 mlua::state::raw::RawLua::create_sequence_from::h644b2052f7d23aee in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.04.rcgu.o
blink-fuzzy-lib>                 mlua::state::raw::RawLua::create_sequence_from::h7789069b08b4a804 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.04.rcgu.o
blink-fuzzy-lib>                 mlua::state::raw::RawLua::create_sequence_from::ha45938fd5908f5b4 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.04.rcgu.o
blink-fuzzy-lib>                 mlua::state::raw::RawLua::create_sequence_from::hf7655908d383840c in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.04.rcgu.o
blink-fuzzy-lib>                 ...
blink-fuzzy-lib>             "_lua_remove", referenced from:
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::h02349fe3935d7a23 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.03.rcgu.o
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::h3ba45f2d70049a7d in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.03.rcgu.o
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::he9a409c3b74406cc in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.03.rcgu.o
blink-fuzzy-lib>                 mlua::util::error::error_traceback::h106d7f6bd0814fb6 in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>                 mlua::util::error::protect_lua_call::h472564b835d19b3a in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>                 mlua::util::error::init_error_registry::error_tostring::h6d66e417f97a91e3 in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::h0b2527685c9eadd8 in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>                 ...
blink-fuzzy-lib>             "_lua_replace", referenced from:
blink-fuzzy-lib>                 mlua::state::util::callback_error_ext::PreallocatedFailure::use::h7da35dee25ec36f2 in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.11.rcgu.o)
blink-fuzzy-lib>                 mlua::state::extra::ExtraData::ref_stack_pop::h94425c21680d829d in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.11.rcgu.o)
blink-fuzzy-lib>                 _$LT$mlua..types..value_ref..ValueRef$u20$as$u20$core..ops..drop..Drop$GT$::drop::hfa9bb02a3c488416 in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.05.rcgu.o)
blink-fuzzy-lib>                 mlua_sys::lua51::compat::lua_rotate::hd985721969624a28 in libmlua_sys-a5adec349e798972.rlib(mlua_sys-a5adec349e798972.mlua_sys.3b5d2894851c5a69-cgu.0.rcgu.o)
blink-fuzzy-lib>                 mlua_sys::lua51::compat::luaL_tolstring::h17b5740a41964916 in libmlua_sys-a5adec349e798972.rlib(mlua_sys-a5adec349e798972.mlua_sys.3b5d2894851c5a69-cgu.0.rcgu.o)
blink-fuzzy-lib>                 mlua_sys::lua51::compat::luaL_traceback::h7bd7ea39b0269469 in libmlua_sys-a5adec349e798972.rlib(mlua_sys-a5adec349e798972.mlua_sys.3b5d2894851c5a69-cgu.0.rcgu.o)
blink-fuzzy-lib>             "_lua_setfield", referenced from:
blink-fuzzy-lib>                 core::ops::function::FnOnce::call_once::h9c3114af3d39f82d in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>             "_lua_setmetatable", referenced from:
blink-fuzzy-lib>                 mlua::state::util::callback_error_ext::hfcede7c33c09ea4a in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.04.rcgu.o
blink-fuzzy-lib>                 mlua::util::error::WrappedFailure::new_userdata::h2e769d18cc48acf5 in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>                 mlua::util::error::init_error_registry::error_tostring::h6d66e417f97a91e3 in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>                 mlua::util::error::init_error_registry::destructed_error::h3c55acdc8f2696d5 in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>                 mlua::util::userdata::push_internal_userdata::h151c09f53efe72d4 in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.11.rcgu.o)
blink-fuzzy-lib>                 mlua::util::userdata::push_internal_userdata::h600402019ae057e2 in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.11.rcgu.o)
blink-fuzzy-lib>                 mlua::util::userdata::push_internal_userdata::hdeeec8c9761617f2 in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.11.rcgu.o)
blink-fuzzy-lib>                 ...
blink-fuzzy-lib>             "_lua_settable", referenced from:
blink-fuzzy-lib>                 mlua::table::Table::set_protected::do_call::h0ee2bea73e4ce993 in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.02.rcgu.o)
blink-fuzzy-lib>             "_lua_settop", referenced from:
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::do_call::h0222a47166145cab (.llvm.13633787418201804418) in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.03.rcgu.o
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::do_call::h9c484615db9d1655 (.llvm.13633787418201804418) in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.03.rcgu.o
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::do_call::hfcddc53e74231224 (.llvm.13633787418201804418) in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.03.rcgu.o
blink-fuzzy-lib>                 mlua::state::util::callback_error_ext::hfcede7c33c09ea4a in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.04.rcgu.o
blink-fuzzy-lib>                 mlua::table::Table::has_metatable::h73a0bd332fbfa926 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.05.rcgu.o
blink-fuzzy-lib>                 mlua::table::Table::set::h8d1ba519104d7986 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.05.rcgu.o
blink-fuzzy-lib>                 _$LT$mlua..util..StackGuard$u20$as$u20$core..ops..drop..Drop$GT$::drop::hcbb1e1abaf294b95 in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.07.rcgu.o)
blink-fuzzy-lib>                 ...
blink-fuzzy-lib>             "_lua_toboolean", referenced from:
blink-fuzzy-lib>                 mlua::table::Table::get::h9b312c6f78bd0cb4 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.05.rcgu.o
blink-fuzzy-lib>                 mlua::state::Lua::create_function::_$u7b$$u7b$closure$u7d$$u7d$::h6735d43aac518eb6 (.llvm.8097749447419422806) in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.08.rcgu.o
blink-fuzzy-lib>                 mlua::state::Lua::create_function::_$u7b$$u7b$closure$u7d$$u7d$::h8492d22836f3ba0c (.llvm.8097749447419422806) in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.08.rcgu.o
blink-fuzzy-lib>                 mlua::state::Lua::create_function::_$u7b$$u7b$closure$u7d$$u7d$::h88f04a705f4c263f (.llvm.8097749447419422806) in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.08.rcgu.o
blink-fuzzy-lib>                 mlua::util::to_string::h8d4e8ade92be2d27 in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.07.rcgu.o)
blink-fuzzy-lib>                 mlua::state::raw::RawLua::stack_value::hee3c31d33cabb822 in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.01.rcgu.o)
blink-fuzzy-lib>                 mlua_sys::lua51::compat::luaL_tolstring::h17b5740a41964916 in libmlua_sys-a5adec349e798972.rlib(mlua_sys-a5adec349e798972.mlua_sys.3b5d2894851c5a69-cgu.0.rcgu.o)
blink-fuzzy-lib>                 ...
blink-fuzzy-lib>             "_lua_tolstring", referenced from:
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::do_call::hfcddc53e74231224 (.llvm.13633787418201804418) in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.03.rcgu.o
blink-fuzzy-lib>                 mlua::state::raw::RawLua::create_string::h0dc2498ecde1ebfe in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.04.rcgu.o
blink-fuzzy-lib>                 mlua::state::raw::RawLua::create_sequence_from::hf7655908d383840c in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.04.rcgu.o
blink-fuzzy-lib>                 mlua::conversion::_$LT$impl$u20$mlua..traits..IntoLua$u20$for$u20$$RF$str$GT$::push_into_stack::h98a36c91ecb6ae5e in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.05.rcgu.o
blink-fuzzy-lib>                 mlua::conversion::_$LT$impl$u20$mlua..traits..FromLua$u20$for$u20$alloc..string..String$GT$::from_stack::h53ad6edbd7bae6ec (.llvm.18386734385317655005) in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.05.rcgu.o
blink-fuzzy-lib>                 mlua::traits::FromLua::from_stack_arg::h8483fc7b5ecbe212 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.08.rcgu.o
blink-fuzzy-lib>                 mlua::util::to_string::h8d4e8ade92be2d27 in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.07.rcgu.o)
blink-fuzzy-lib>                 ...
blink-fuzzy-lib>             "_lua_tonumber", referenced from:
blink-fuzzy-lib>                 mlua::conversion::_$LT$impl$u20$mlua..traits..FromLua$u20$for$u20$i32$GT$::from_stack::h1253e032a762aa83 in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.03.rcgu.o)
blink-fuzzy-lib>                 mlua::conversion::_$LT$impl$u20$mlua..traits..FromLua$u20$for$u20$u16$GT$::from_stack::h2fad6c5142404c5f in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.03.rcgu.o)
blink-fuzzy-lib>                 mlua::conversion::_$LT$impl$u20$mlua..traits..FromLua$u20$for$u20$u32$GT$::from_stack::h4d4534a5502cec1f in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.03.rcgu.o)
blink-fuzzy-lib>                 mlua::conversion::_$LT$impl$u20$mlua..traits..FromLua$u20$for$u20$usize$GT$::from_stack::h6859f0bf653f94a4 in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.03.rcgu.o)
blink-fuzzy-lib>                 mlua::util::to_string::h8d4e8ade92be2d27 in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.07.rcgu.o)
blink-fuzzy-lib>                 mlua::state::Lua::coerce_number::hd6317031c484366f in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.13.rcgu.o)
blink-fuzzy-lib>                 mlua::state::Lua::coerce_integer::h6ca5369b946e4675 in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.13.rcgu.o)
blink-fuzzy-lib>                 ...
blink-fuzzy-lib>             "_lua_topointer", referenced from:
blink-fuzzy-lib>                 mlua::table::Table::has_metatable::h73a0bd332fbfa926 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.05.rcgu.o
blink-fuzzy-lib>                 mlua::util::to_string::h8d4e8ade92be2d27 in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.07.rcgu.o)
blink-fuzzy-lib>                 mlua::state::raw::RawLua::init_from_ptr::hb6fbb5e2d783652b in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.01.rcgu.o)
blink-fuzzy-lib>                 mlua::util::userdata::get_internal_userdata::h04a8a454b5e5a769 in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.11.rcgu.o)
blink-fuzzy-lib>                 mlua::state::extra::ExtraData::init::h2a35fadd871483e1 in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.11.rcgu.o)
blink-fuzzy-lib>                 mlua_sys::lua51::compat::luaL_tolstring::h17b5740a41964916 in libmlua_sys-a5adec349e798972.rlib(mlua_sys-a5adec349e798972.mlua_sys.3b5d2894851c5a69-cgu.0.rcgu.o)
blink-fuzzy-lib>             "_lua_tothread", referenced from:
blink-fuzzy-lib>                 mlua::state::raw::RawLua::stack_value::hee3c31d33cabb822 in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.01.rcgu.o)
blink-fuzzy-lib>             "_lua_touserdata", referenced from:
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::do_call::h0222a47166145cab (.llvm.13633787418201804418) in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.03.rcgu.o
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::do_call::h9c484615db9d1655 (.llvm.13633787418201804418) in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.03.rcgu.o
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::do_call::hfcddc53e74231224 (.llvm.13633787418201804418) in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.03.rcgu.o
blink-fuzzy-lib>                 mlua::util::error::init_error_registry::error_tostring::h6d66e417f97a91e3 in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::do_call::h025f69ea2463ee8e (.llvm.12195235548980861070) in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::do_call::h02b054eb79c6f3f5 (.llvm.12195235548980861070) in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>                 mlua::util::error::protect_lua_closure::do_call::h2ce6bb75ceb0d89d (.llvm.12195235548980861070) in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.00.rcgu.o)
blink-fuzzy-lib>                 ...
blink-fuzzy-lib>             "_lua_type", referenced from:
blink-fuzzy-lib>                 mlua::state::util::callback_error_ext::hfcede7c33c09ea4a in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.04.rcgu.o
blink-fuzzy-lib>                 mlua::conversion::_$LT$impl$u20$mlua..traits..FromLua$u20$for$u20$alloc..string..String$GT$::from_stack::h53ad6edbd7bae6ec (.llvm.18386734385317655005) in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.05.rcgu.o
blink-fuzzy-lib>                 mlua::table::Table::get::h612ec8f1f59ffda4 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.05.rcgu.o
blink-fuzzy-lib>                 mlua::table::Table::get::h617ef3062be924b2 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.05.rcgu.o
blink-fuzzy-lib>                 mlua::table::Table::get::h720dbdc9a6cb3d08 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.05.rcgu.o
blink-fuzzy-lib>                 mlua::table::Table::get::h9b312c6f78bd0cb4 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.05.rcgu.o
blink-fuzzy-lib>                 _$LT$blink_cmp_fuzzy..lsp_item..LspItem$u20$as$u20$mlua..traits..FromLua$GT$::from_lua::h0a55f6ee56718140 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.05.rcgu.o
blink-fuzzy-lib>                 ...
blink-fuzzy-lib>             "_lua_typename", referenced from:
blink-fuzzy-lib>                 mlua::util::to_string::h8d4e8ade92be2d27 in libmlua-2d48081cedd4d72e.rlib(mlua-2d48081cedd4d72e.mlua.2f1885b003cca007-cgu.07.rcgu.o)
blink-fuzzy-lib>                 mlua_sys::lua51::compat::luaL_tolstring::h17b5740a41964916 in libmlua_sys-a5adec349e798972.rlib(mlua_sys-a5adec349e798972.mlua_sys.3b5d2894851c5a69-cgu.0.rcgu.o)
blink-fuzzy-lib>             "_lua_xmove", referenced from:
blink-fuzzy-lib>                 mlua::state::raw::RawLua::create_string::h0dc2498ecde1ebfe in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.04.rcgu.o
blink-fuzzy-lib>                 mlua::state::raw::RawLua::create_sequence_from::h052551609c0b2df4 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.04.rcgu.o
blink-fuzzy-lib>                 mlua::state::raw::RawLua::create_sequence_from::h0eb4955514565636 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.04.rcgu.o
blink-fuzzy-lib>                 mlua::state::raw::RawLua::create_sequence_from::h644b2052f7d23aee in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.04.rcgu.o
blink-fuzzy-lib>                 mlua::state::raw::RawLua::create_sequence_from::h7789069b08b4a804 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.04.rcgu.o
blink-fuzzy-lib>                 mlua::state::raw::RawLua::create_sequence_from::ha45938fd5908f5b4 in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.04.rcgu.o
blink-fuzzy-lib>                 mlua::state::raw::RawLua::create_sequence_from::hf7655908d383840c in blink_cmp_fuzzy.blink_cmp_fuzzy.af0231ebc99734c3-cgu.04.rcgu.o
blink-fuzzy-lib>                 ...
blink-fuzzy-lib>           ld: symbol(s) not found for architecture arm64
blink-fuzzy-lib>           clang: error: linker command failed with exit code 1 (use -v to see invocation)
blink-fuzzy-lib>
blink-fuzzy-lib>
blink-fuzzy-lib> error: could not compile `blink-cmp-fuzzy` (lib) due to 1 previous error
error: Cannot build '/nix/store/jksxiwwx09ixmx2r1ak2h2kmqydmaryd-blink-fuzzy-lib-1.8.0.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/iv55ddkycsv4p32ah54m4w5qxyswiw91-blink-fuzzy-lib-1.8.0
```
### Additional context

Same error with a few other neovim vimPlugins building their rust lib on darwin now.

- avante-nvim
- fff-nvim
- blink-cmp
- codesnap-nvim

Seems like a recent Rust 1.91 linker change became stricter about undefined symbols.

Not sure if we just want to do a workaround for now or find a better solution.
```nix
      RUSTFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-C link-arg=-undefined -C link-arg=dynamic_lookup";
```
### System metadata

- system: `"aarch64-darwin"`
 - host os: `Darwin 25.0.0, macOS 26.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.32.4`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/qkph2sflcz4i39krcsk6zjk16jr9w3s4-source`

### Notify maintainers

@NixOS/neovim

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/464168
