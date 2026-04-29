From: "mtul0729" <mtul0729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.11] siyuan: 3.6.2 -> 3.6.5 (#512241)
Date: Wed, 29 Apr 2026 01:19:21 +0000
Message-ID: <514603.c4340212381@nixpkgs.nixlore.dev>
In-Reply-To: <514603@nixpkgs.nixlore.dev>
References: <514603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514603#issuecomment-4340212381
X-GitHub-Login: mtul0729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This difference is expected.

On `master`, #512241 updates `siyuan` from `3.6.4` to `3.6.5`.
On `release-25.11`, the package is still `3.6.2`, so the backport necessarily becomes `3.6.2 -> 3.6.5`.

There is no extra functional change beyond adapting the patch to the older release branch.

Verification done locally:
- `nix build .#siyuan --no-link`
- `nixpkgs-review pr --no-shell --post-result 514603`

Both succeeded on `x86_64-linux`.
