From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.89.0 -> 0.92.0
Date: Sun, 25 Jan 2026 20:54:21 +0000
Message-ID: <483705.c3797222576@nixpkgs.nixlore.dev>
In-Reply-To: <483705@nixpkgs.nixlore.dev>
References: <483705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483705#issuecomment-3797222576
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 483705`
Commit: [`a6a9c6480fc5b39424547efc63c4f2c69a3ad2c1`](https://github.com/NixOS/nixpkgs/commit/a6a9c6480fc5b39424547efc63c4f2c69a3ad2c1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a6a9c6480fc5b39424547efc63c4f2c69a3ad2c1..pull/483705/head))
Merge: [`47ba599e60c999bebfe0750f242af210b577f572`](https://github.com/NixOS/nixpkgs/commit/47ba599e60c999bebfe0750f242af210b577f572)

Logs: https://github.com/delafthi/nixpkgs-review-gha/actions/runs/21339183406

---
### `x86_64-linux`

  :x: 1 package failed to build:

- codex

---

Error logs: `x86_64-linux`

codex
<pre>      inlined from &#x27;int i2c_ASN1_BIT_STRING(const ASN1_BIT_STRING*, unsigned char**)&#x27; at /build/source/codex-rs/target/x86_64-unknown-linux-gnu/release/build/rama-boring-sys-d706dd8e7e9f0af3/out/boringssl/crypto/asn1/a_bitstr.cc:90:17:
  /nix/store/rwalsamz4246k8f1zzxa54qx7w3fbzdg-glibc-2.42-47-dev/include/bits/string_fortified.h:29:33: error: &#x27;void* __builtin_memcpy(void*, const void*, long unsigned int)&#x27; specified bound between 18446744071562067968 and 18446744073709551615 exceeds maximum object size 9223372036854775807 [-Werror=stringop-overflow=]
     29 |   return __builtin___memcpy_chk (__dest, __src, __len,
        |          ~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~
     30 |                                  __glibc_objsize0 (__dest));
        |                                  ~~~~~~~~~~~~~~~~~~~~~~~~~~
  cc1plus: all warnings being treated as errors
  make[3]: *** [CMakeFiles/crypto.dir/build.make:93: CMakeFiles/crypto.dir/crypto/asn1/a_bitstr.cc.o] Error 1
  make[3]: *** Waiting for unfinished jobs....
  make[2]: *** [CMakeFiles/Makefile2:1219: CMakeFiles/crypto.dir/all] Error 2
  make[1]: *** [CMakeFiles/Makefile2:1258: CMakeFiles/ssl.dir/rule] Error 2
  make: *** [Makefile:608: ssl] Error 2

  thread &#x27;main&#x27; (10330) panicked at /build/codex-0.91.0-vendor/cmake-0.1.57/src/lib.rs:1132:5:

  command did not execute successfully, got: exit status: 2

  build script failed, must exit now
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- codex

---

Error logs: `aarch64-linux`

codex
<pre>      inlined from &#x27;int i2c_ASN1_BIT_STRING(const ASN1_BIT_STRING*, unsigned char**)&#x27; at /build/source/codex-rs/target/aarch64-unknown-linux-gnu/release/build/rama-boring-sys-ada52e9fee6755fd/out/boringssl/crypto/asn1/a_bitstr.cc:90:17:
  /nix/store/5d312v017ffzy1w5bbgdb82hikmc88g3-glibc-2.42-47-dev/include/bits/string_fortified.h:29:33: error: &#x27;void* __builtin_memcpy(void*, const void*, long unsigned int)&#x27; specified bound between 18446744071562067968 and 18446744073709551615 exceeds maximum object size 9223372036854775807 [-Werror=stringop-overflow=]
     29 |   return __builtin___memcpy_chk (__dest, __src, __len,
        |          ~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~
     30 |                                  __glibc_objsize0 (__dest));
        |                                  ~~~~~~~~~~~~~~~~~~~~~~~~~~
  cc1plus: all warnings being treated as errors
  make[3]: *** [CMakeFiles/crypto.dir/build.make:93: CMakeFiles/crypto.dir/crypto/asn1/a_bitstr.cc.o] Error 1
  make[3]: *** Waiting for unfinished jobs....
  make[2]: *** [CMakeFiles/Makefile2:1219: CMakeFiles/crypto.dir/all] Error 2
  make[1]: *** [CMakeFiles/Makefile2:1258: CMakeFiles/ssl.dir/rule] Error 2
  make: *** [Makefile:608: ssl] Error 2

  thread &#x27;main&#x27; (10243) panicked at /build/codex-0.91.0-vendor/cmake-0.1.57/src/lib.rs:1132:5:

  command did not execute successfully, got: exit status: 2

  build script failed, must exit now
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>
