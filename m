From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vimPlugins.nvim-spectre
Date: Tue, 25 Nov 2025 11:05:45 +0000
Message-ID: <464899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464899
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce
```text
spectre_oxi>   = note: Undefined symbols for architecture arm64:
spectre_oxi>             "_luaL_ref", referenced from:
spectre_oxi>                 spectre_oxi::spectre_oxi::hbfa7e3a4e677a792 in spectre_oxi.spectre_oxi.2498f65a4f385826-cgu.0.rcgu.o
spectre_oxi>             "_lua_createtable", referenced from:
spectre_oxi>                 nvim_oxi::entrypoint::entrypoint::h2ec6ae2bfed45833 in spectre_oxi.spectre_oxi.2498f65a4f385826-cgu.1.rcgu.o
spectre_oxi>                 _$LT$oxi_types..object..Object$u20$as$u20$oxi_luajit..pushable..Pushable$GT$::push::h46e2079a080c5c2e in liboxi_types-3d1ce9758fa22451.rlib(oxi_types-3d1ce9758fa22451.oxi_types.724f42610c8fec4a-cgu.1.rcgu.o)
spectre_oxi>             "_lua_error", referenced from:
spectre_oxi>                 oxi_luajit::utils::handle_error::hbe3b5792478f4a3b (.llvm.9763804001058921224) in spectre_oxi.spectre_oxi.2498f65a4f385826-cgu.1.rcgu.o
spectre_oxi>                 oxi_luajit::utils::handle_error::h5066099bddde1dda in liboxi_luajit-871e770510344e3b.rlib(oxi_luajit-871e770510344e3b.oxi_luajit.6adc4cc99d281069-cgu.0.rcgu.o)
spectre_oxi>             "_lua_gettop", referenced from:
spectre_oxi>                 _$LT$alloc..string..String$u20$as$u20$oxi_luajit..poppable..Poppable$GT$::pop::h3732223fc75406ec in liboxi_luajit-871e770510344e3b.rlib(oxi_luajit-871e770510344e3b.oxi_luajit.6adc4cc99d281069-cgu.1.rcgu.o)
spectre_oxi>                 oxi_luajit::utils::grow_stack::h57a47a23c11af354 in liboxi_luajit-871e770510344e3b.rlib(oxi_luajit-871e770510344e3b.oxi_luajit.6adc4cc99d281069-cgu.0.rcgu.o)
spectre_oxi>                 _$LT$i32$u20$as$u20$oxi_luajit..poppable..Poppable$GT$::pop::h58a66a0a5c5cb7a9 in liboxi_luajit-871e770510344e3b.rlib(oxi_luajit-871e770510344e3b.oxi_luajit.6adc4cc99d281069-cgu.2.rcgu.o)
spectre_oxi>             "_lua_newuserdata", referenced from:
spectre_oxi>                 spectre_oxi::spectre_oxi::hbfa7e3a4e677a792 in spectre_oxi.spectre_oxi.2498f65a4f385826-cgu.0.rcgu.o
spectre_oxi>             "_lua_pushboolean", referenced from:
spectre_oxi>                 _$LT$bool$u20$as$u20$oxi_luajit..pushable..Pushable$GT$::push::h3a6b25bcd7058f79 in liboxi_luajit-871e770510344e3b.rlib(oxi_luajit-871e770510344e3b.oxi_luajit.6adc4cc99d281069-cgu.0.rcgu.o)
spectre_oxi>             "_lua_pushcclosure", referenced from:
spectre_oxi>                 spectre_oxi::spectre_oxi::hbfa7e3a4e677a792 in spectre_oxi.spectre_oxi.2498f65a4f385826-cgu.0.rcgu.o
spectre_oxi>             "_lua_pushinteger", referenced from:
spectre_oxi>                 _$LT$i64$u20$as$u20$oxi_luajit..pushable..Pushable$GT$::push::hbb371a13e1d05ffa in liboxi_luajit-871e770510344e3b.rlib(oxi_luajit-871e770510344e3b.oxi_luajit.6adc4cc99d281069-cgu.0.rcgu.o)
spectre_oxi>             "_lua_pushlstring", referenced from:
spectre_oxi>                 oxi_luajit::utils::handle_error::hbe3b5792478f4a3b (.llvm.9763804001058921224) in spectre_oxi.spectre_oxi.2498f65a4f385826-cgu.1.rcgu.o
spectre_oxi>                 nvim_oxi::entrypoint::entrypoint::h2ec6ae2bfed45833 in spectre_oxi.spectre_oxi.2498f65a4f385826-cgu.1.rcgu.o
spectre_oxi>                 _$LT$alloc..string..String$u20$as$u20$oxi_luajit..pushable..Pushable$GT$::push::hb716c0f5b8aac313 in liboxi_luajit-871e770510344e3b.rlib(oxi_luajit-871e770510344e3b.oxi_luajit.6adc4cc99d281069-cgu.1.rcgu.o)
spectre_oxi>                 oxi_luajit::utils::handle_error::h5066099bddde1dda in liboxi_luajit-871e770510344e3b.rlib(oxi_luajit-871e770510344e3b.oxi_luajit.6adc4cc99d281069-cgu.0.rcgu.o)
spectre_oxi>                 _$LT$oxi_types..object..Object$u20$as$u20$oxi_luajit..pushable..Pushable$GT$::push::h46e2079a080c5c2e in liboxi_types-3d1ce9758fa22451.rlib(oxi_types-3d1ce9758fa22451.oxi_types.724f42610c8fec4a-cgu.1.rcgu.o)
spectre_oxi>             "_lua_pushnil", referenced from:
spectre_oxi>                 _$LT$$LP$$RP$$u20$as$u20$oxi_luajit..pushable..Pushable$GT$::push::h653ae4c7bb551ff4 in liboxi_luajit-871e770510344e3b.rlib(oxi_luajit-871e770510344e3b.oxi_luajit.6adc4cc99d281069-cgu.0.rcgu.o)
spectre_oxi>             "_lua_pushnumber", referenced from:
spectre_oxi>                 _$LT$f64$u20$as$u20$oxi_luajit..pushable..Pushable$GT$::push::hdac11b542dababad in liboxi_luajit-871e770510344e3b.rlib(oxi_luajit-871e770510344e3b.oxi_luajit.6adc4cc99d281069-cgu.0.rcgu.o)
spectre_oxi>             "_lua_rawgeti", referenced from:
spectre_oxi>                 _$LT$oxi_types..object..Object$u20$as$u20$oxi_luajit..pushable..Pushable$GT$::push::h46e2079a080c5c2e in liboxi_types-3d1ce9758fa22451.rlib(oxi_types-3d1ce9758fa22451.oxi_types.724f42610c8fec4a-cgu.1.rcgu.o)
spectre_oxi>             "_lua_rawset", referenced from:
spectre_oxi>                 nvim_oxi::entrypoint::entrypoint::h2ec6ae2bfed45833 in spectre_oxi.spectre_oxi.2498f65a4f385826-cgu.1.rcgu.o
spectre_oxi>                 _$LT$oxi_types..object..Object$u20$as$u20$oxi_luajit..pushable..Pushable$GT$::push::h46e2079a080c5c2e in liboxi_types-3d1ce9758fa22451.rlib(oxi_types-3d1ce9758fa22451.oxi_types.724f42610c8fec4a-cgu.1.rcgu.o)
spectre_oxi>             "_lua_rawseti", referenced from:
spectre_oxi>                 _$LT$oxi_types..object..Object$u20$as$u20$oxi_luajit..pushable..Pushable$GT$::push::h46e2079a080c5c2e in liboxi_types-3d1ce9758fa22451.rlib(oxi_types-3d1ce9758fa22451.oxi_types.724f42610c8fec4a-cgu.1.rcgu.o)
spectre_oxi>             "_lua_settop", referenced from:
spectre_oxi>                 _$LT$alloc..string..String$u20$as$u20$oxi_luajit..poppable..Poppable$GT$::pop::h3732223fc75406ec in liboxi_luajit-871e770510344e3b.rlib(oxi_luajit-871e770510344e3b.oxi_luajit.6adc4cc99d281069-cgu.1.rcgu.o)
spectre_oxi>                 oxi_luajit::utils::grow_stack::h57a47a23c11af354 in liboxi_luajit-871e770510344e3b.rlib(oxi_luajit-871e770510344e3b.oxi_luajit.6adc4cc99d281069-cgu.0.rcgu.o)
spectre_oxi>                 _$LT$i32$u20$as$u20$oxi_luajit..poppable..Poppable$GT$::pop::h58a66a0a5c5cb7a9 in liboxi_luajit-871e770510344e3b.rlib(oxi_luajit-871e770510344e3b.oxi_luajit.6adc4cc99d281069-cgu.2.rcgu.o)
spectre_oxi>             "_lua_tointeger", referenced from:
spectre_oxi>                 _$LT$i32$u20$as$u20$oxi_luajit..poppable..Poppable$GT$::pop::h58a66a0a5c5cb7a9 in liboxi_luajit-871e770510344e3b.rlib(oxi_luajit-871e770510344e3b.oxi_luajit.6adc4cc99d281069-cgu.2.rcgu.o)
spectre_oxi>             "_lua_tolstring", referenced from:
spectre_oxi>                 _$LT$alloc..string..String$u20$as$u20$oxi_luajit..poppable..Poppable$GT$::pop::h3732223fc75406ec in liboxi_luajit-871e770510344e3b.rlib(oxi_luajit-871e770510344e3b.oxi_luajit.6adc4cc99d281069-cgu.1.rcgu.o)
spectre_oxi>             "_lua_touserdata", referenced from:
spectre_oxi>                 oxi_luajit::function::store::c_fun::hd5c6167aa6f6e7c3 in liboxi_luajit-871e770510344e3b.rlib(oxi_luajit-871e770510344e3b.oxi_luajit.6adc4cc99d281069-cgu.1.rcgu.o)
spectre_oxi>             "_lua_type", referenced from:
spectre_oxi>                 _$LT$alloc..string..String$u20$as$u20$oxi_luajit..poppable..Poppable$GT$::pop::h3732223fc75406ec in liboxi_luajit-871e770510344e3b.rlib(oxi_luajit-871e770510344e3b.oxi_luajit.6adc4cc99d281069-cgu.1.rcgu.o)
spectre_oxi>                 _$LT$i32$u20$as$u20$oxi_luajit..poppable..Poppable$GT$::pop::h58a66a0a5c5cb7a9 in liboxi_luajit-871e770510344e3b.rlib(oxi_luajit-871e770510344e3b.oxi_luajit.6adc4cc99d281069-cgu.2.rcgu.o)
spectre_oxi>           ld: symbol(s) not found for architecture arm64
spectre_oxi>           clang: error: linker command failed with exit code 1 (use -v to see invocation)
spectre_oxi>
spectre_oxi> error: could not compile `spectre_oxi` (lib) due to 1 previous error
error: builder for '/nix/store/dwllpk088vyy4wzslp4rn1v2g86i8iry-spectre_oxi-0-unstable-2025-05-13.drv' failed with exit code 101;
       last 25 log lines:
       >             "_lua_rawgeti", referenced from:
       >                 _$LT$oxi_types..object..Object$u20$as$u20$oxi_luajit..pushable..Pushable$GT$::push::h46e2079a080c5c2e in liboxi_types-3d1ce9758fa22451.rlib(oxi_types-3d1ce9758fa22451.oxi_types.724f42610c8fec4a-cgu.1.rcgu.o)
       >             "_lua_rawset", referenced from:
       >                 nvim_oxi::entrypoint::entrypoint::h2ec6ae2bfed45833 in spectre_oxi.spectre_oxi.2498f65a4f385826-cgu.1.rcgu.o
       >                 _$LT$oxi_types..object..Object$u20$as$u20$oxi_luajit..pushable..Pushable$GT$::push::h46e2079a080c5c2e in liboxi_types-3d1ce9758fa22451.rlib(oxi_types-3d1ce9758fa22451.oxi_types.724f42610c8fec4a-cgu.1.rcgu.o)
       >             "_lua_rawseti", referenced from:
       >                 _$LT$oxi_types..object..Object$u20$as$u20$oxi_luajit..pushable..Pushable$GT$::push::h46e2079a080c5c2e in liboxi_types-3d1ce9758fa22451.rlib(oxi_types-3d1ce9758fa22451.oxi_types.724f42610c8fec4a-cgu.1.rcgu.o)
       >             "_lua_settop", referenced from:
       >                 _$LT$alloc..string..String$u20$as$u20$oxi_luajit..poppable..Poppable$GT$::pop::h3732223fc75406ec in liboxi_luajit-871e770510344e3b.rlib(oxi_luajit-871e770510344e3b.oxi_luajit.6adc4cc99d281069-cgu.1.rcgu.o)
       >                 oxi_luajit::utils::grow_stack::h57a47a23c11af354 in liboxi_luajit-871e770510344e3b.rlib(oxi_luajit-871e770510344e3b.oxi_luajit.6adc4cc99d281069-cgu.0.rcgu.o)
       >                 _$LT$i32$u20$as$u20$oxi_luajit..poppable..Poppable$GT$::pop::h58a66a0a5c5cb7a9 in liboxi_luajit-871e770510344e3b.rlib(oxi_luajit-871e770510344e3b.oxi_luajit.6adc4cc99d281069-cgu.2.rcgu.o)
       >             "_lua_tointeger", referenced from:
       >                 _$LT$i32$u20$as$u20$oxi_luajit..poppable..Poppable$GT$::pop::h58a66a0a5c5cb7a9 in liboxi_luajit-871e770510344e3b.rlib(oxi_luajit-871e770510344e3b.oxi_luajit.6adc4cc99d281069-cgu.2.rcgu.o)
       >             "_lua_tolstring", referenced from:
       >                 _$LT$alloc..string..String$u20$as$u20$oxi_luajit..poppable..Poppable$GT$::pop::h3732223fc75406ec in liboxi_luajit-871e770510344e3b.rlib(oxi_luajit-871e770510344e3b.oxi_luajit.6adc4cc99d281069-cgu.1.rcgu.o)
       >             "_lua_touserdata", referenced from:
       >                 oxi_luajit::function::store::c_fun::hd5c6167aa6f6e7c3 in liboxi_luajit-871e770510344e3b.rlib(oxi_luajit-871e770510344e3b.oxi_luajit.6adc4cc99d281069-cgu.1.rcgu.o)
       >             "_lua_type", referenced from:
       >                 _$LT$alloc..string..String$u20$as$u20$oxi_luajit..poppable..Poppable$GT$::pop::h3732223fc75406ec in liboxi_luajit-871e770510344e3b.rlib(oxi_luajit-871e770510344e3b.oxi_luajit.6adc4cc99d281069-cgu.1.rcgu.o)
       >                 _$LT$i32$u20$as$u20$oxi_luajit..poppable..Poppable$GT$::pop::h58a66a0a5c5cb7a9 in liboxi_luajit-871e770510344e3b.rlib(oxi_luajit-871e770510344e3b.oxi_luajit.6adc4cc99d281069-cgu.2.rcgu.o)
       >           ld: symbol(s) not found for architecture arm64
       >           clang: error: linker command failed with exit code 1 (use -v to see invocation)
       >
       >
       > error: could not compile `spectre_oxi` (lib) due to 1 previous error
       For full logs, run 'nix-store -l /nix/store/dwllpk088vyy4wzslp4rn1v2g86i8iry-spectre_oxi-0-unstable-2025-05-13.drv'.
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/315078260

### Relevant log output
```console
$ nix-store --read-log /nix/store/dwllpk088vyy4wzslp4rn1v2g86i8iry-spectre_oxi-0-unstable-2025-05-13.drv
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/9362j6ci8097y0bgn60him3912chl7x3-source
source root is source/spectre_oxi
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /private/tmp/nix-build-spectre_oxi-0-unstable-2025-05-13.drv-0/source/spectre_oxi/Cargo.lock and /private/tmp/nix-build-spectre_oxi-0-unstable-2025-05-13.drv-0/spectre_oxi-0-unstable-2025-05-13-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargoBuildHook
cargoBuildHook flags: -j 12 --target aarch64-apple-darwin --offline --profile release
   Compiling proc-macro2 v1.0.69
   Compiling unicode-ident v1.0.12
   Compiling thiserror v1.0.50
   Compiling libc v0.2.150
   Compiling serde v1.0.192
   Compiling once_cell v1.18.0
   Compiling memchr v2.6.4
   Compiling bit-vec v0.6.3
   Compiling regex-syntax v0.8.2
   Compiling nvim-oxi v0.3.0
   Compiling lazy_static v1.4.0
   Compiling bit-set v0.5.3
   Compiling aho-corasick v1.1.2
   Compiling quote v1.0.33
   Compiling regex-automata v0.4.3
   Compiling syn v2.0.39
   Compiling thiserror-impl v1.0.50
   Compiling serde_derive v1.0.192
   Compiling serde_repr v0.1.17
   Compiling oxi-macros v0.3.0
   Compiling fancy-regex v0.13.0
   Compiling oxi-luajit v0.3.0
   Compiling oxi-types v0.3.0
   Compiling oxi-api v0.3.0
   Compiling spectre_oxi v0.1.0 (/private/tmp/nix-build-spectre_oxi-0-unstable-2025-05-13.drv-0/source/spectre_oxi)
error: linking with `/nix/store/qk20nysrc2170f1mal5k6r0axqn6jmfj-clang-wrapper-21.1.2/bin/cc` failed: exit status: 1
  |
  = note:  "/nix/store/qk20nysrc2170f1mal5k6r0axqn6jmfj-clang-wrapper-21.1.2/bin/cc" "-Wl,-exported_symbols_list" "-Wl,/private/tmp/nix-build-spectre_oxi-0-unstable-2025-05-13.drv-0/rustckaE3C0/list" "/private/tmp/nix-build-spectre_oxi-0-unstable-2025-05-13.drv-0/rustckaE3C0/symbols.o" "<7 object files omitted>" "/private/tmp/nix-build-spectre_oxi-0-unstable-2025-05-13.drv-0/source/spectre_oxi/target/aarch64-apple-darwin/release/deps/{libfancy_regex-087ce0a4f2509425,libbit_set-3f4e26f86f2c458f,libbit_vec-d24cfd51e39ffd1a,libregex_automata-b72bea9fcfcbe35b,libaho_corasick-4e8b8893c43901f1,libmemchr-852a333f64acb6b0,libregex_syntax-c97b7b34d526c76c,libnvim_oxi-e43fc6657cc44044,liboxi_api-554610d547b08cb4,liboxi_types-3d1ce9758fa22451,liblibc-eaa6329434ff4722,libserde-9b1bbb06f6d1264a,liboxi_luajit-871e770510344e3b,libonce_cell-95adcd01c0c053c4,libthiserror-596907a75ccd5fd7,liblazy_static-bce78af5730d0347}.rlib" "<sysroot>/lib/rustlib/aarch64-apple-darwin/lib/{libstd-*,libpanic_unwind-*,libobject-*,libmemchr-*,libaddr2line-*,libgimli-*,libcfg_if-*,librustc_demangle-*,libstd_detect-*,libhashbrown-*,librustc_std_workspace_alloc-*,libminiz_oxide-*,libadler2-*,libunwind-*,liblibc-*,librustc_std_workspace_core-*,liballoc-*,libcore-*,libcompiler_builtins-*}.rlib" "-liconv" "-lSystem" "-lc" "-lm" "-arch" "arm64" "-mmacosx-version-min=14.0.0" "-o" "/private/tmp/nix-build-spectre_oxi-0-unstable-2025-05-13.drv-0/source/spectre_oxi/target/aarch64-apple-darwin/release/deps/libspectre_oxi.dylib" "-Wl,-dead_strip" "-dynamiclib" "-nodefaultlibs" "/private/tmp/nix-build-spectre_oxi-0-unstable-2025-05-13.drv-0/source/spectre_oxi/target/aarch64-apple-darwin/release/deps/spectre_oxi_audit_data.o" "-Wl,-u,_AUDITABLE_VERSION_INFO"
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: Undefined symbols for architecture arm64:
            "_luaL_ref", referenced from:
                spectre_oxi::spectre_oxi::hbfa7e3a4e677a792 in spectre_oxi.spectre_oxi.2498f65a4f385826-cgu.0.rcgu.o
            "_lua_createtable", referenced from:
                nvim_oxi::entrypoint::entrypoint::h2ec6ae2bfed45833 in spectre_oxi.spectre_oxi.2498f65a4f385826-cgu.1.rcgu.o
                _$LT$oxi_types..object..Object$u20$as$u20$oxi_luajit..pushable..Pushable$GT$::push::h46e2079a080c5c2e in liboxi_types-3d1ce9758fa22451.rlib(oxi_types-3d1ce9758fa22451.oxi_types.724f42610c8fec4a-cgu.1.rcgu.o)
            "_lua_error", referenced from:
                oxi_luajit::utils::handle_error::hbe3b5792478f4a3b (.llvm.9763804001058921224) in spectre_oxi.spectre_oxi.2498f65a4f385826-cgu.1.rcgu.o
                oxi_luajit::utils::handle_error::h5066099bddde1dda in liboxi_luajit-871e770510344e3b.rlib(oxi_luajit-871e770510344e3b.oxi_luajit.6adc4cc99d281069-cgu.0.rcgu.o)
            "_lua_gettop", referenced from:
                _$LT$alloc..string..String$u20$as$u20$oxi_luajit..poppable..Poppable$GT$::pop::h3732223fc75406ec in liboxi_luajit-871e770510344e3b.rlib(oxi_luajit-871e770510344e3b.oxi_luajit.6adc4cc99d281069-cgu.1.rcgu.o)
                oxi_luajit::utils::grow_stack::h57a47a23c11af354 in liboxi_luajit-871e770510344e3b.rlib(oxi_luajit-871e770510344e3b.oxi_luajit.6adc4cc99d281069-cgu.0.rcgu.o)
                _$LT$i32$u20$as$u20$oxi_luajit..poppable..Poppable$GT$::pop::h58a66a0a5c5cb7a9 in liboxi_luajit-871e770510344e3b.rlib(oxi_luajit-871e770510344e3b.oxi_luajit.6adc4cc99d281069-cgu.2.rcgu.o)
            "_lua_newuserdata", referenced from:
                spectre_oxi::spectre_oxi::hbfa7e3a4e677a792 in spectre_oxi.spectre_oxi.2498f65a4f385826-cgu.0.rcgu.o
            "_lua_pushboolean", referenced from:
                _$LT$bool$u20$as$u20$oxi_luajit..pushable..Pushable$GT$::push::h3a6b25bcd7058f79 in liboxi_luajit-871e770510344e3b.rlib(oxi_luajit-871e770510344e3b.oxi_luajit.6adc4cc99d281069-cgu.0.rcgu.o)
            "_lua_pushcclosure", referenced from:
                spectre_oxi::spectre_oxi::hbfa7e3a4e677a792 in spectre_oxi.spectre_oxi.2498f65a4f385826-cgu.0.rcgu.o
            "_lua_pushinteger", referenced from:
                _$LT$i64$u20$as$u20$oxi_luajit..pushable..Pushable$GT$::push::hbb371a13e1d05ffa in liboxi_luajit-871e770510344e3b.rlib(oxi_luajit-871e770510344e3b.oxi_luajit.6adc4cc99d281069-cgu.0.rcgu.o)
            "_lua_pushlstring", referenced from:
                oxi_luajit::utils::handle_error::hbe3b5792478f4a3b (.llvm.9763804001058921224) in spectre_oxi.spectre_oxi.2498f65a4f385826-cgu.1.rcgu.o
                nvim_oxi::entrypoint::entrypoint::h2ec6ae2bfed45833 in spectre_oxi.spectre_oxi.2498f65a4f385826-cgu.1.rcgu.o
                _$LT$alloc..string..String$u20$as$u20$oxi_luajit..pushable..Pushable$GT$::push::hb716c0f5b8aac313 in liboxi_luajit-871e770510344e3b.rlib(oxi_luajit-871e770510344e3b.oxi_luajit.6adc4cc99d281069-cgu.1.rcgu.o)
                oxi_luajit::utils::handle_error::h5066099bddde1dda in liboxi_luajit-871e770510344e3b.rlib(oxi_luajit-871e770510344e3b.oxi_luajit.6adc4cc99d281069-cgu.0.rcgu.o)
                _$LT$oxi_types..object..Object$u20$as$u20$oxi_luajit..pushable..Pushable$GT$::push::h46e2079a080c5c2e in liboxi_types-3d1ce9758fa22451.rlib(oxi_types-3d1ce9758fa22451.oxi_types.724f42610c8fec4a-cgu.1.rcgu.o)
            "_lua_pushnil", referenced from:
                _$LT$$LP$$RP$$u20$as$u20$oxi_luajit..pushable..Pushable$GT$::push::h653ae4c7bb551ff4 in liboxi_luajit-871e770510344e3b.rlib(oxi_luajit-871e770510344e3b.oxi_luajit.6adc4cc99d281069-cgu.0.rcgu.o)
            "_lua_pushnumber", referenced from:
                _$LT$f64$u20$as$u20$oxi_luajit..pushable..Pushable$GT$::push::hdac11b542dababad in liboxi_luajit-871e770510344e3b.rlib(oxi_luajit-871e770510344e3b.oxi_luajit.6adc4cc99d281069-cgu.0.rcgu.o)
            "_lua_rawgeti", referenced from:
                _$LT$oxi_types..object..Object$u20$as$u20$oxi_luajit..pushable..Pushable$GT$::push::h46e2079a080c5c2e in liboxi_types-3d1ce9758fa22451.rlib(oxi_types-3d1ce9758fa22451.oxi_types.724f42610c8fec4a-cgu.1.rcgu.o)
            "_lua_rawset", referenced from:
                nvim_oxi::entrypoint::entrypoint::h2ec6ae2bfed45833 in spectre_oxi.spectre_oxi.2498f65a4f385826-cgu.1.rcgu.o
                _$LT$oxi_types..object..Object$u20$as$u20$oxi_luajit..pushable..Pushable$GT$::push::h46e2079a080c5c2e in liboxi_types-3d1ce9758fa22451.rlib(oxi_types-3d1ce9758fa22451.oxi_types.724f42610c8fec4a-cgu.1.rcgu.o)
            "_lua_rawseti", referenced from:
                _$LT$oxi_types..object..Object$u20$as$u20$oxi_luajit..pushable..Pushable$GT$::push::h46e2079a080c5c2e in liboxi_types-3d1ce9758fa22451.rlib(oxi_types-3d1ce9758fa22451.oxi_types.724f42610c8fec4a-cgu.1.rcgu.o)
            "_lua_settop", referenced from:
                _$LT$alloc..string..String$u20$as$u20$oxi_luajit..poppable..Poppable$GT$::pop::h3732223fc75406ec in liboxi_luajit-871e770510344e3b.rlib(oxi_luajit-871e770510344e3b.oxi_luajit.6adc4cc99d281069-cgu.1.rcgu.o)
                oxi_luajit::utils::grow_stack::h57a47a23c11af354 in liboxi_luajit-871e770510344e3b.rlib(oxi_luajit-871e770510344e3b.oxi_luajit.6adc4cc99d281069-cgu.0.rcgu.o)
                _$LT$i32$u20$as$u20$oxi_luajit..poppable..Poppable$GT$::pop::h58a66a0a5c5cb7a9 in liboxi_luajit-871e770510344e3b.rlib(oxi_luajit-871e770510344e3b.oxi_luajit.6adc4cc99d281069-cgu.2.rcgu.o)
            "_lua_tointeger", referenced from:
                _$LT$i32$u20$as$u20$oxi_luajit..poppable..Poppable$GT$::pop::h58a66a0a5c5cb7a9 in liboxi_luajit-871e770510344e3b.rlib(oxi_luajit-871e770510344e3b.oxi_luajit.6adc4cc99d281069-cgu.2.rcgu.o)
            "_lua_tolstring", referenced from:
                _$LT$alloc..string..String$u20$as$u20$oxi_luajit..poppable..Poppable$GT$::pop::h3732223fc75406ec in liboxi_luajit-871e770510344e3b.rlib(oxi_luajit-871e770510344e3b.oxi_luajit.6adc4cc99d281069-cgu.1.rcgu.o)
            "_lua_touserdata", referenced from:
                oxi_luajit::function::store::c_fun::hd5c6167aa6f6e7c3 in liboxi_luajit-871e770510344e3b.rlib(oxi_luajit-871e770510344e3b.oxi_luajit.6adc4cc99d281069-cgu.1.rcgu.o)
            "_lua_type", referenced from:
                _$LT$alloc..string..String$u20$as$u20$oxi_luajit..poppable..Poppable$GT$::pop::h3732223fc75406ec in liboxi_luajit-871e770510344e3b.rlib(oxi_luajit-871e770510344e3b.oxi_luajit.6adc4cc99d281069-cgu.1.rcgu.o)
                _$LT$i32$u20$as$u20$oxi_luajit..poppable..Poppable$GT$::pop::h58a66a0a5c5cb7a9 in liboxi_luajit-871e770510344e3b.rlib(oxi_luajit-871e770510344e3b.oxi_luajit.6adc4cc99d281069-cgu.2.rcgu.o)
          ld: symbol(s) not found for architecture arm64
          clang: error: linker command failed with exit code 1 (use -v to see invocation)


error: could not compile `spectre_oxi` (lib) due to 1 previous error
```
### Additional context

_No response_

### System metadata
```console
$ nix-shell --include nixpkgs=https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz --packages nix-info --run "nix-info --markdown"
$ nix run nixpkgs#nix-info -- "--markdown"
$ nix shell nixpkgs#nix-info --command nix-info --markdown
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.0.0, macOS 26.0.1`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `not found`
```
### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/464899
