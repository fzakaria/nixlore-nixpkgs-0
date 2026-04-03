From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_search: 0.22.4 -> 0.22.5
Date: Fri, 03 Apr 2026 15:10:08 +0000
Message-ID: <506313.c4183880405@nixpkgs.nixlore.dev>
In-Reply-To: <506313@nixpkgs.nixlore.dev>
References: <506313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506313#issuecomment-4183880405
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 506313`
Commit: `516a9dd3dd0244f70657294cf67f4490ae08a7a1`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- postgresql15Packages.pg_search
- postgresql16Packages.pg_search
- postgresqlPackages.pg_search (postgresql17Packages.pg_search)
- postgresql18Packages.pg_search

---

Error logs: `x86_64-linux`

postgresql15Packages.pg_search
<pre>    16: std::thread::local::LocalKey&lt;T&gt;::with
    17: tokio::runtime::context::set_scheduler
    18: tokio::runtime::scheduler::current_thread::CoreGuard::enter
    19: tokio::runtime::scheduler::current_thread::CoreGuard::block_on
    20: tokio::runtime::scheduler::current_thread::CurrentThread::block_on::{{closure}}
    21: tokio::runtime::context::runtime::enter_runtime
    22: tokio::runtime::scheduler::current_thread::CurrentThread::block_on
    23: tokio::runtime::runtime::Runtime::block_on_inner
    24: tokio::runtime::runtime::Runtime::block_on
    25: build_script_build::main
    26: core::ops::function::FnOnce::call_once
    27: std::sys::backtrace::__rust_begin_short_backtrace
    28: std::rt::lang_start::{{closure}}
    29: std::rt::lang_start_internal
    30: std::rt::lang_start
    31: main
    32: __libc_start_call_main
    33: __libc_start_main_alias_2
    34: _start }
warning: build failed, waiting for other jobs to finish...</pre>
