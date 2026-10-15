From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfetch: init at 1.0.1
Date: Thu, 15 Oct 2026 21:02:03 +0000
Message-ID: <566894.r5539888053@nixpkgs.nixlore.dev>
In-Reply-To: <566894@nixpkgs.nixlore.dev>
References: <566894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566894#pullrequestreview-5539888053
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
failures:

---- cache::tests::test_cache_set_get stdout ----

thread 'cache::tests::test_cache_set_get' (6976) panicked at src/cache.rs:103:9:
assertion `left == right` failed
  left: None
 right: Some("tsg_value")
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- wasm::host::exec::tests::allowlisted_program_returns_output stdout ----

thread 'wasm::host::exec::tests::allowlisted_program_returns_output' (7189) panicked at src/wasm/host/exec.rs:132:81:
run: HostCallError { kind: Failed, message: "failed to start 'echo'" }

failures:
    cache::tests::test_cache_set_get
    wasm::host::exec::tests::allowlisted_program_returns_output

test result: FAILED. 216 passed; 2 failed; 1 ignored; 0 measured; 0 filtered out; finished in 1.01s
```
