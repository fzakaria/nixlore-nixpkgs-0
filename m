From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deno: build librusty_v8 from source
Date: Mon, 02 Mar 2026 12:31:04 +0000
Message-ID: <489526.c3984110727@nixpkgs.nixlore.dev>
In-Reply-To: <489526@nixpkgs.nixlore.dev>
References: <489526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489526#issuecomment-3984110727
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
rusty-v8> test dropped_context_slots_on_kept_context ... ok
rusty-v8> test slots_auto_boxing ... ok
rusty-v8> <unknown>:0: Uncaught bar
rusty-v8> ../../../../third_party/libc++/src/include/__vector/vector.h:416: libc++ Hardening assertion __n < size() failed: vector[] index out of bounds
rusty-v8> error: test failed, to rerun pass `--test slots`
rusty-v8>
rusty-v8> Caused by:
rusty-v8>   process didn't exit successfully: `/build/source/target/x86_64-unknown-linux-gnu/release/deps/slots-49f3fb10a6079930 --skip=ui --skip=scope` (signal: 6, SIGABRT: process abort signal)
```
on matching commit `08149363d40e02de8755090d6502cf4a4d5821c1`
