From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: 0.0.26 -> 0.0.27
Date: Wed, 01 Apr 2026 08:12:16 +0000
Message-ID: <505495.c4168330032@nixpkgs.nixlore.dev>
In-Reply-To: <505495@nixpkgs.nixlore.dev>
References: <505495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505495#issuecomment-4168330032
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 505495`
Commit: `cf3a25759c997c8faa5962ebc69dbd3bc72c7abc`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- python313Packages.ty
- python313Packages.ty.dist
- python314Packages.ty
- python314Packages.ty.dist
- ty

---

Error logs: `x86_64-linux`

ty
<pre>test file_selection::explicit_path_overrides_exclude_force_exclude ... ok
test test_quiet_output ... ok
test python_environment::check_venv_resolution_with_working_venv ... ok
test python_environment::check_venv_resolution_without_working_venv ... ok

failures:

---- python_environment::ty_system_environment_and_local_venv stdout ----

thread &#x27;python_environment::ty_system_environment_and_local_venv&#x27; (19014) panicked at /build/ty-0.0.27-vendor/source-registry-0/insta-cmd-0.6.0/src/spawn.rs:103:27:
called `Result::unwrap()` on an `Err` value: Os { code: 26, kind: ExecutableFileBusy, message: &quot;Text file busy&quot; }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    python_environment::ty_system_environment_and_local_venv

test result: FAILED. 117 passed; 1 failed; 0 ignored; 0 measured; 4 filtered out; finished in 1.45s

error: test failed, to rerun pass `-p ty --test cli`</pre>
