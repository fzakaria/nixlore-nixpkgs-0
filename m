From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/tests/strings.sh: accept Nix and Lix error wording
Date: Thu, 22 Oct 2026 01:13:42 +0000
Message-ID: <574183.c6330261190@nixpkgs.nixlore.dev>
In-Reply-To: <574183@nixpkgs.nixlore.dev>
References: <574183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574183#issuecomment-6330261190
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-574183-to-release-26.05 origin/release-26.05
cd .worktree/backport-574183-to-release-26.05
git switch --create backport-574183-to-release-26.05
git cherry-pick -x 48cb3699170f4839affdca23f0e7bd4abea532cd db996807d1c139566b8549183cc8cf0375e5ceea 355f7e1e06e3e6bb25398a0a1e7f4155d9d600ea
```
