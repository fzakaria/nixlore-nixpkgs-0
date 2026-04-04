From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 2.7.4 -> 2.7.9
Date: Sat, 04 Apr 2026 11:34:06 +0000
Message-ID: <504701.c4186980085@nixpkgs.nixlore.dev>
In-Reply-To: <504701@nixpkgs.nixlore.dev>
References: <504701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504701#issuecomment-4186980085
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still getting this error on master (aarch64-linux):

```
error: builder for '/nix/store/7nl40dh2xi7fgy7rh8qajjizcc6kljsj-deno-2.7.9.drv' failed with exit code 101;
       >    Compiling deno_ops_compile_test_runner v0.2.0 (/build/source/libs/ops/compile_test_runner)
       > error[E0308]: mismatched types
       >     --> libs/core/uv_compat/tests.rs:1794:15
       >      |
       > 1794 |         base: msg.as_ptr() as *mut i8,
       >      |               ^^^^^^^^^^^^^^^^^^^^^^^ expected `*mut u8`, found `*mut i8`
       >      |
       >      = note: expected raw pointer `*mut u8`
       >                 found raw pointer `*mut i8`
       >
