From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.22.0 -> 0.23.0
Date: Mon, 25 Aug 2025 00:31:55 +0000
Message-ID: <435576.c3218499548@nixpkgs.nixlore.dev>
In-Reply-To: <435576@nixpkgs.nixlore.dev>
References: <435576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435576#issuecomment-3218499548
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 435576`
Commit: `dc5fe36e8b05c98eeccc5c9336f308a670813158`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- codex

---

Error logs: `x86_64-linux`

codex
<pre>
---- azure_overrides_assign_properties_used_for_responses_url stdout ----

thread 'azure_overrides_assign_properties_used_for_responses_url' panicked at core/tests/client.rs:599:67:
called `Result::unwrap()` on an `Err` value: NotPresent

---- env_var_overrides_loaded_auth stdout ----

thread 'env_var_overrides_loaded_auth' panicked at core/tests/client.rs:675:67:
called `Result::unwrap()` on an `Err` value: NotPresent
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    azure_overrides_assign_properties_used_for_responses_url
    env_var_overrides_loaded_auth

test result: FAILED. 7 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

error: test failed, to rerun pass `-p codex-core --test client`</pre>
