From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] art-standalone: add vixl for arm platform support
Date: Mon, 20 Oct 2025 15:14:24 +0000
Message-ID: <453809.c3422529756@nixpkgs.nixlore.dev>
In-Reply-To: <453809@nixpkgs.nixlore.dev>
References: <453809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453809#issuecomment-3422529756
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i tried to cross-compile with pkgsCross.aarch64-multiplatform.android-translation-layer but i get:
```
error: builder for '/nix/store/r5m8rx8m8b6l4sbgkf8p4p9zjv4swl8q-art-standalone-aarch64-unknown-linux-gnu-0-unstable-2025-09-03.drv' failed with exit code 2;
       last 25 log lines:
       > Export includes file: libbase/Android.mk -- out/host/linux-x86/obj/SHARED_LIBRARIES/libbase_intermediates/export_includes
       > Export includes file: art/sigchainlib/Android.mk -- out/host/linux-x86/obj/SHARED_LIBRARIES/libsigchain_intermediates/export_includes
       > Export includes file: art/dex2oat/Android.mk -- out/host/linux-x86/obj/STATIC_LIBRARIES/libart-dex2oat_intermediates/export_includes
       > Export includes file: libziparchive/Android.mk -- out/host/linux-x86/obj/SHARED_LIBRARIES/libziparchive_intermediates/export_includes
       > target Generated: libartbase <= art/libartbase/arch/instruction_set.h
       > Import includes file: out/host/linux-x86/obj/SHARED_LIBRARIES/libbase_intermediates/import_includes
       > target Generated: libartbase <= art/libartbase/base/allocator.h
       > target Generated: libartbase <= art/libartbase/base/unix_file/fd_file.h
       > Export includes file: system/core/libutils/Android.mk -- out/host/linux-x86/obj/SHARED_LIBRARIES/libutils_intermediates/export_includes
       > Export includes file: system/core/libutils/binder/Android.mk -- out/host/linux-x86/obj/STATIC_LIBRARIES/libutils_binder_intermediates/export_includes
       > Import includes file: out/host/linux-x86/obj/STATIC_LIBRARIES/libutils_binder_intermediates/import_includes
       > Import includes file: out/host/linux-x86/obj/SHARED_LIBRARIES/libartpalette_intermediates/import_includes
       > target Generated: libdexfile <= art/libdexfile/dex/dex_file.h
       > target Generated: libdexfile <= art/libdexfile/dex/dex_file_layout.h
       > target Generated: libdexfile <= art/libdexfile/dex/dex_instruction.h
       > target Generated: libdexfile <= art/libdexfile/dex/dex_instruction_utils.h
       > target Generated: libdexfile <= art/libdexfile/dex/invoke_type.h
       > target Generated: libdexfile <= art/libdexfile/dex/method_reference.h
       > Import includes file: out/host/linux-x86/obj/SHARED_LIBRARIES/libdexfile_intermediates/import_includes
       > target Generated: libart-compiler <= art/tools/cpp-define-generator/asm_defines.cc
       > target Generated: libart-compiler <= art/compiler/driver/compiler_options.h
       > target Generated: libart-compiler <= art/compiler/linker/linker_patch.h
       > /nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/bash: line 1: g++: command not found
       > make: *** [art/compiler/Android.mk:212: out/host/linux-x86/gen/SHARED_LIBRARIES/libart-compiler_intermediates/asm_defines.S] Error 127
       > make: *** Waiting for unfinished jobs....
       For full logs, run:
         nix log /nix/store/r5m8rx8m8b6l4sbgkf8p4p9zjv4swl8q-art-standalone-aarch64-unknown-linux-gnu-0-unstable-2025-09-03.drv
```
