From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agent-browser: 0.25.4 -> 0.27.0
Date: Mon, 20 Apr 2026 19:48:58 +0000
Message-ID: <511044.r4142992135@nixpkgs.nixlore.dev>
In-Reply-To: <511044@nixpkgs.nixlore.dev>
References: <511044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511044#pullrequestreview-4142992135
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We got a test failure:

```
failures:
---- native::actions::tests::test_default_timeout_ms_from_env stdout ----
thread 'native::actions::tests::test_default_timeout_ms_from_env' (4353) panicked at src/native/actions.rs:8321:9:
assertion `left == right` failed
  left: 30000
 right: 3000
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
failures:
    native::actions::tests::test_default_timeout_ms_from_env
test result: FAILED. 675 passed; 1 failed; 65 ignored; 0 measured; 0 filtered out; finished in 6.03s
```
