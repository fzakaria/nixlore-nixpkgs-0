From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: 0.0.7 -> 0.0.8
Date: Mon, 29 Dec 2025 14:55:58 +0000
Message-ID: <475061.c3696746210@nixpkgs.nixlore.dev>
In-Reply-To: <475061@nixpkgs.nixlore.dev>
References: <475061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475061#issuecomment-3696746210
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 475061`
Commit: `9b99e40a9b6a51fd7caa6c44049babe4921adde3`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- ty

---

Error logs: `x86_64-linux`

ty
<pre>test user_configuration ... ok
test python_environment::check_venv_resolution_without_working_venv ... ok
test test_quiet_output ... ok
test python_environment::check_venv_resolution_with_working_venv ... ok

failures:

---- python_environment::ty_environment_and_discovered_venv stdout ----

thread &#x27;python_environment::ty_environment_and_discovered_venv&#x27; (15753) panicked at /build/ty-0.0.8-vendor/insta-cmd-0.6.0/src/spawn.rs:103:27:
called `Result::unwrap()` on an `Err` value: Os { code: 26, kind: ExecutableFileBusy, message: &quot;Text file busy&quot; }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    python_environment::ty_environment_and_discovered_venv

test result: FAILED. 94 passed; 1 failed; 0 ignored; 0 measured; 3 filtered out; finished in 0.66s

error: test failed, to rerun pass `-p ty --test cli`</pre>
