From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] luaPackages: update on 2026-07-13
Date: Tue, 14 Jul 2026 07:47:39 +0000
Message-ID: <541516.c4966618207@nixpkgs.nixlore.dev>
In-Reply-To: <541516@nixpkgs.nixlore.dev>
References: <541516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541516#issuecomment-4966618207
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pinnacle looks like it could be a flaky UI test 

```
         > lua panicked: runtime error: tests/integration/api/window.rs:111:7: tests/integration/api/window.rs:111:2: attempt to index a nil value
         > stack traceback:
         >    [C]: in ?
         >       [C]: in function 'error'
         >        tests/integration/api/window.rs:111:7: in local 'run_fn'
         >        ...5.4-pinnacle-client-api-0.2.4/share/lua/5.4/pinnacle.lua:200: in function 'pinnacle.run'
         >     tests/integration/api/window.rs:111:1: in main chunk
         > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
         >
         > thread 'api::window::window_handle_close' (31535) panicked at tests/integration/api/window.rs:111:26:
         > called `Result::unwrap()` on an `Err` value: Any { .. }
         >
         >
         > failures:
         >     api::window::window_handle_close
         >
```
