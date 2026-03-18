From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grocy: enforce data directory presence
Date: Wed, 18 Mar 2026 14:56:54 +0000
Message-ID: <500821.r3968476024@nixpkgs.nixlore.dev>
In-Reply-To: <500821@nixpkgs.nixlore.dev>
References: <500821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500821#pullrequestreview-3968476024
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Do we need to add this to `phpfpm-grocy.service`?

Otherwise LGTM

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 500821 --additional-package grocy.tests`
Commit: `ab992d712942cf54bc12a891c6295307d6be31c3`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- grocy.tests.grocy

Reviewed-by: diogotcorreia <diogotcorreia@users.noreply.github.com>
