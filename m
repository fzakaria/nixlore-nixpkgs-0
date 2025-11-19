From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-continuwuity: 0.5.0-rc.8 -> 0.5.0-rc.8.1
Date: Wed, 19 Nov 2025 15:52:42 +0000
Message-ID: <462795.r3483510433@nixpkgs.nixlore.dev>
In-Reply-To: <462795@nixpkgs.nixlore.dev>
References: <462795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462795#pullrequestreview-3483510433
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I also think this should be backported to 25.05, as it fixes relevant bugs in rc.8, mainly:
> Resolved several issues with state resolution v2.1 (room version 12)

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 462795 --additional-package matrix-continuwuity.tests`
Commit: `7c0fd32cd9df7f6475a78007e301419556209254`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- matrix-continuwuity
- matrix-continuwuity.tests.matrix-continuwuity
- matrix-continuwuity.tests.version

Reviewed-by: diogotcorreia <diogotcorreia@users.noreply.github.com>
