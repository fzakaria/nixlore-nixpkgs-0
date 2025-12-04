From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: 0.0.1-alpha.29 -> 0.0.1-alpha.31
Date: Thu, 04 Dec 2025 20:28:46 +0000
Message-ID: <467553.c3614202613@nixpkgs.nixlore.dev>
In-Reply-To: <467553@nixpkgs.nixlore.dev>
References: <467553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467553#issuecomment-3614202613
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 467553`
Commit: `239ccbbc0902d8ecafca7a01b660c2709416ab38`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- ty

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ty

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- ty

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- ty

---

Error logs: `x86_64-linux`

ty
<pre>test user_configuration ... ok
test python_environment::check_venv_resolution_without_working_venv ... ok
test python_environment::check_venv_resolution_with_working_venv ... ok
test test_quiet_output ... ok

failures:

---- python_environment::ty_environment_and_active_environment stdout ----

thread &#x27;python_environment::ty_environment_and_active_environment&#x27; (12020) panicked at /build/ty-0.0.1-alpha.31-vendor/insta-cmd-0.6.0/src/spawn.rs:103:27:
called `Result::unwrap()` on an `Err` value: Os { code: 26, kind: ExecutableFileBusy, message: &quot;Text file busy&quot; }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    python_environment::ty_environment_and_active_environment

test result: FAILED. 92 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.26s

error: test failed, to rerun pass `-p ty --test cli`</pre>
