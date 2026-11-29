From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lux-cli: 0.55.1 -> 0.55.3
Date: Sun, 29 Nov 2026 10:14:21 +0000
Message-ID: <593997.c7254300645@nixpkgs.nixlore.dev>
In-Reply-To: <593997@nixpkgs.nixlore.dev>
References: <593997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593997#issuecomment-7254300645
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
lua-0.55.3/lib/lua/5.1
  error: Cannot build '/nix/store/9rh221ykpbzznnqa7j95d8a7347mczjk-lux-cli-0.55.3.drv'.
         Reason: builder failed with exit code 101.
         Output paths:
           /nix/store/2pzjlmjmyfbmwa4w9rgr8zbgwrl31w1w-lux-cli-0.55.3
         Last 25 log lines:
         > To exit type 'exit()' or <C-d>.
         >
         > test run_lua::tests::test_run_lua ... ok
         >
         > failures:
         >
         > ---- utils::github_metadata::tests::test_fetch_metadata stdout ----
         >
         > thread 'utils::github_metadata::tests::test_fetch_metadata' (347486) panicked at /nix/build/nix-4192-143885749/lux-cli-0.55.3-vendor/source-registry-0/httptest-0.16.4/src/server.rs:33:36:
         > called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }
         > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
         >
         > ---- utils::github_metadata::tests::test_fetch_metadata_without_contributors stdout ----
         >
         > thread 'utils::github_metadata::tests::test_fetch_metadata_without_contributors' (347488) panicked at /nix/build/nix-4192-143885749/lux-cli-0.55.3-vendor/source-registry-0/httptest-0.16.4/src/server.rs:33:36:
         > called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }
         >
         >
         > failures:
         >     utils::github_metadata::tests::test_fetch_metadata
         >     utils::github_metadata::tests::test_fetch_metadata_without_contributors
         >
         > test result: FAILED. 37 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.75s
         >
         > error: test failed, to rerun pass `--lib`
         For full logs, run:
           nix log /nix/store/9rh221ykpbzznnqa7j95d8a7347mczjk-lux-cli-0.55.3.drv
  1 package failed to build:
  lux-cli
```
Will need to investigate this...
