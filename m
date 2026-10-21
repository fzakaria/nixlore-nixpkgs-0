From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dms-shell: rename to dux-shell, 1.6.3 -> 2.0.0
Date: Wed, 21 Oct 2026 08:32:10 +0000
Message-ID: <576705.c6311635010@nixpkgs.nixlore.dev>
In-Reply-To: <576705@nixpkgs.nixlore.dev>
References: <576705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576705#issuecomment-6311635010
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 576705`
Commit: [`b4c5f4881ef716466ac2d2771730dc558c792cc5`](https://github.com/NixOS/nixpkgs/commit/b4c5f4881ef716466ac2d2771730dc558c792cc5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b4c5f4881ef716466ac2d2771730dc558c792cc5..pull/576705/head))
Merge: [`df552803764f9db91fc3a0263ea7035b14a3a572`](https://github.com/NixOS/nixpkgs/commit/df552803764f9db91fc3a0263ea7035b14a3a572)

Triggered by @schembriaiden (81376423)
Logs: https://github.com/schembriaiden/nixpkgs-review-gha/actions/runs/39568961419/attempts/1

---
### `x86_64-linux`
:fast_forward: 5 packages present in ofBorgs evaluation, but not found in the checkout:

- dankcalendar
- dgop
- dms-greeter
- dms-shell
- dsearch
:fast_forward: 2 packages blacklisted:

- tests.nixos-functions.nixos-test
- nixos-install-tools
:white_check_mark: 5 packages built:

- dux-calendar
- dux-dgop
- dux-greeter
- dux-search
- dux-shell

---
### `aarch64-linux`
:fast_forward: 5 packages present in ofBorgs evaluation, but not found in the checkout:

- dankcalendar
- dgop
- dms-greeter
- dms-shell
- dsearch
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:white_check_mark: 5 packages built:

- dux-calendar
- dux-dgop
- dux-greeter
- dux-search
- dux-shell

---
### `aarch64-darwin` (sandbox = relaxed)
:fast_forward: 2 packages present in ofBorgs evaluation, but not found in the checkout:

- dgop
- dsearch
:x: 2 packages failed to build:

- dux-dgop
- dux-search
