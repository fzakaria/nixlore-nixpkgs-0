From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llmserve: init at 0.0.8
Date: Thu, 30 Apr 2026 09:34:14 +0000
Message-ID: <515018.c4351320786@nixpkgs.nixlore.dev>
In-Reply-To: <515018@nixpkgs.nixlore.dev>
References: <515018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515018#issuecomment-4351320786
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 515018`
Commit: [`ec495ae8f713cc40cef180334de16744f1b24d2d`](https://github.com/NixOS/nixpkgs/commit/ec495ae8f713cc40cef180334de16744f1b24d2d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ec495ae8f713cc40cef180334de16744f1b24d2d..pull/515018/head))
Merge: [`f24a3fcd5f97850682fefabd767b576876dc020d`](https://github.com/NixOS/nixpkgs/commit/f24a3fcd5f97850682fefabd767b576876dc020d)

Logs: https://github.com/afh/nixpkgs-review-gha/actions/runs/25157746005

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- llmserve

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- llmserve

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- llmserve

---

Error logs: `x86_64-darwin`

llmserve
<pre>test serve_and_rotate_backends ... ignored
test vision_models_detected ... ignored
test config_presets_resolve_per_backend ... FAILED
test backend_detection_is_consistent ... ok

failures:

---- config_presets_resolve_per_backend stdout ----

thread &#x27;config_presets_resolve_per_backend&#x27; (58470) panicked at tests/serve_integration.rs:62:63:
bind to ephemeral port: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    config_presets_resolve_per_backend

test result: FAILED. 4 passed; 1 failed; 4 ignored; 0 measured; 0 filtered out; finished in 0.04s

error: test failed, to rerun pass `--test serve_integration`</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- llmserve

---

Error logs: `aarch64-darwin`

llmserve
<pre>test serve_and_rotate_backends ... ignored
test vision_models_detected ... ignored
test preset_extra_args_roundtrip ... ok
test backend_detection_is_consistent ... ok

failures:

---- config_presets_resolve_per_backend stdout ----

thread &#x27;config_presets_resolve_per_backend&#x27; (164878) panicked at tests/serve_integration.rs:62:63:
bind to ephemeral port: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    config_presets_resolve_per_backend

test result: FAILED. 4 passed; 1 failed; 4 ignored; 0 measured; 0 filtered out; finished in 0.03s

error: test failed, to rerun pass `--test serve_integration`</pre>
