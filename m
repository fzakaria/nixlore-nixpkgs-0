From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alistral: Add shell completions
Date: Fri, 26 Dec 2025 09:56:50 +0000
Message-ID: <474218.c3692612421@nixpkgs.nixlore.dev>
In-Reply-To: <474218@nixpkgs.nixlore.dev>
References: <474218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474218#issuecomment-3692612421
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 474218`
Commit: [`29c05cb7deced156840a2ca19df5ea0f02bccf42`](https://github.com/NixOS/nixpkgs/commit/29c05cb7deced156840a2ca19df5ea0f02bccf42) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/29c05cb7deced156840a2ca19df5ea0f02bccf42..pull/474218/head))
Merge: [`2cfe772571d975e952a2d52994e1bd6f7f0f4b4d`](https://github.com/NixOS/nixpkgs/commit/2cfe772571d975e952a2d52994e1bd6f7f0f4b4d)

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/20520105915

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- alistral

---

Error logs: `x86_64-darwin`

alistral
<pre>Executing cargoInstallHook
[mThe application panicked (crashed).The application panicked (crashed).

Message:  Message:  [mCouldn&#x27;t create config directory: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }Couldn&#x27;t create config directory: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }

Location: Location: [malistral_cli/src/utils/constants/paths.rsalistral_cli/src/utils/constants/paths.rs::[m1818

Backtrace omitted. Run with RUST_BACKTRACE=1 environment variable to display it.
Run with RUST_BACKTRACE=full to include source snippets.
The application panicked (crashed).
Message:  Couldn&#x27;t create config directory: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }
Location: alistral_cli/src/utils/constants/paths.rs:18

Backtrace omitted. Run with RUST_BACKTRACE=1 environment variable to display it.
Run with RUST_BACKTRACE=full to include source snippets.

Backtrace omitted. Run with RUST_BACKTRACE=1 environment variable to display it.
Run with RUST_BACKTRACE=full to include source snippets.
ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/4i2zfdh6qqg2yz2v3n15wb6gsqprgx7c-alistral-0.6.3/share/bash-completion/completions/alistral.bash&#x27; does not exist or has zero size</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- alistral

---

Error logs: `aarch64-darwin`

alistral
<pre>Executing cargoInstallHook
The application panicked (crashed).
essage:  mhe application panicked (crashed).36m
Couldn&#x27;t create config directory: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }Message:  Couldn&#x27;t create config directory: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }[
31Location: mhe application panicked (crashed).35m
alistral_cli/src/utils/constants/paths.rs:18

Backtrace omitted. Run with RUST_BACKTRACE=1 environment variable to display it.Message:
Run with RUST_BACKTRACE=full to include source snippets.
Couldn&#x27;t create config directory: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }
Location: [35malistral_cli/src/utils/constants/paths.rs
Location: :[alistral_cli/src/utils/constants/paths.rs:18

Backtrace omitted. Run with RUST_BACKTRACE=1 environment variable to display it.
Run with RUST_BACKTRACE=full to include source snippets.
35m18

Backtrace omitted. Run with RUST_BACKTRACE=1 environment variable to display it.
Run with RUST_BACKTRACE=full to include source snippets.
ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/lgf2lyas8az0hfh1phhwyy57gbxa52x6-alistral-0.6.3/share/bash-completion/completions/alistral.bash&#x27; does not exist or has zero size</pre>
