From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bazarr: fix unit: add RequiresMountsFor for data directory
Date: Mon, 20 Apr 2026 10:22:41 +0000
Message-ID: <505446.r4139152180@nixpkgs.nixlore.dev>
In-Reply-To: <505446@nixpkgs.nixlore.dev>
References: <505446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505446#pullrequestreview-4139152180
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think we should be using `StateDirectory` for this as well, but given the current state of the module I'll accept this. Something to keep in mind as potential future improvements.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 505446 --additional-package bazarr.tests`
Commit: `8d982dd6ca4f91c8c31c641fb90eb7843457cfb1`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- bazarr.tests.smoke-test

Reviewed-by: diogotcorreia <diogotcorreia@users.noreply.github.com>
