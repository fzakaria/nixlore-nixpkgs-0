From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] tela-icon-theme: 2025-02-10 -> 2026-07-07, add novalkun as maintainer
Date: Sun, 20 Sep 2026 15:43:11 +0000
Message-ID: <565267.c5750819296@nixpkgs.nixlore.dev>
In-Reply-To: <565267@nixpkgs.nixlore.dev>
References: <565267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565267#issuecomment-5750819296
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of #564167 (merged to master). I checked that the diff is identical to the one on master and built `tela-icon-theme` on top of `release-26.05` with this change applied: `nix-build -A tela-icon-theme` succeeds on x86_64-linux and installs the Tela icon variants. Not tested on aarch64 (the package is not available on darwin).

This is a routine version bump of an icon theme with no breaking changes, plus adding myself as maintainer of the package on the stable branch as well.

Disclosure per the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy): the original commit was prepared with Claude Code (Claude Sonnet 5), see the `Assisted-by` trailer. I reviewed the diff and the build result myself.
