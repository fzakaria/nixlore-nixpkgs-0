From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] nixos/incus: fix incus containers being wrongly restarted on package update whilst softDaemonRestart is set
Date: Fri, 17 Jul 2026 13:27:40 +0000
Message-ID: <539550.c5003764262@nixpkgs.nixlore.dev>
In-Reply-To: <539550@nixpkgs.nixlore.dev>
References: <539550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539550#issuecomment-5003764262
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 539550 --additional-package incus.tests --additional-package incus-lts.tests`
Commit: `ce9342a2531e3f501c6bf291ced9c3f1cf9b6cce`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- incus-lts.tests
- incus.tests
