From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_martin:_1.4.0_=E2=86=92_1.9.1?=
Date: Thu, 30 Apr 2026 19:09:30 +0000
Message-ID: <508728.c4355450049@nixpkgs.nixlore.dev>
In-Reply-To: <508728@nixpkgs.nixlore.dev>
References: <508728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508728#issuecomment-4355450049
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
martin>   thread 'main' (11600) panicked at /build/martin-1.8.2-vendor/source-registry-0/maplibre_native-0.4.5/build.rs:491:17:
martin>   Failed to build maplibre native: No such file or directory (os error 2)
martin>   stack backtrace:
martin>      0:     0x555555d709f5 - <std::sys::backtrace::BacktraceLock::print::DisplayBacktrace as core::fmt::Display>::fmt::h530ac34e196461be
martin>      1:     0x555555da211a - core::fmt::write::hfebbe83a528033c1
martin>      2:     0x555555d71576 - std::io::default_write_fmt::h0ba17d3fe335279a
martin>      3:     0x555555d6daa6 - std::panicking::default_hook::{{closure}}::h19be2464c5c0a285
martin>      4:     0x555555d6d948 - std::panicking::default_hook::h613c80136145dcc7
martin>      5:     0x555555d6dcdb - std::panicking::panic_with_hook::hb09a36a2026ab877
martin>      6:     0x555555d6db58 - std::panicking::panic_handler::{{closure}}::ha4299fe6dc67fbbc
martin>      7:     0x555555d6d309 - std::sys::backtrace::__rust_end_short_backtrace::hafec91f98267cfd4
martin>      8:     0x555555d694cd - __rustc[cba8e45071337d10]::rust_begin_unwind
martin>      9:     0x5555555fc89c - core::panicking::panic_fmt::h41b75fcbafe65d21
martin>     10:     0x555555609cd0 - build_script_build::build_mln::h0e4584a275bbcc23
martin>                                  at /build/martin-1.8.2-vendor/source-registry-0/maplibre_native-0.4.5/build.rs:491:17
martin>     11:     0x555555608ad0 - build_script_build::main::h6f8bbe1077d2470e
martin>                                  at /build/martin-1.8.2-vendor/source-registry-0/maplibre_native-0.4.5/build.rs:583:9
martin>     12:     0x5555555fe66b - core::ops::function::FnOnce::call_once::hdfa128aa4e2ac997
martin>                                  at /build/rustc-1.94.0-src/library/core/src/ops/function.rs:250:5
martin>     13:     0x55555560ae0e - std::sys::backtrace::__rust_begin_short_backtrace::h1865948642414ccc
martin>                                  at /build/rustc-1.94.0-src/library/std/src/sys/backtrace.rs:166:18
martin>     14:     0x5555555fd6d1 - std::rt::lang_start::{{closure}}::h8a65d1a8d96fa276
martin>                                  at /build/rustc-1.94.0-src/library/std/src/rt.rs:206:18
martin>     15:     0x555555d6bfb4 - std::rt::lang_start_internal::h68c86ce285fb0520
martin>     16:     0x5555555fd6b7 - std::rt::lang_start::h7df121e8799e696b
martin>                                  at /build/rustc-1.94.0-src/library/std/src/rt.rs:205:5
martin>     17:     0x55555560f2ae - main
martin>     18:     0x7ffff742b285 - __libc_start_call_main
martin>     19:     0x7ffff742b338 - __libc_start_main_alias_2
martin>     20:     0x5555555fc8c5 - _start
martin>     21:                0x0 - <unknown>
```
