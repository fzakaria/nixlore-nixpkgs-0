From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_21: 21.1.0-rc1 -> 21.1.0-rc2
Date: Sat, 04 Oct 2025 22:28:36 +0000
Message-ID: <429385.c3368576520@nixpkgs.nixlore.dev>
In-Reply-To: <429385@nixpkgs.nixlore.dev>
References: <429385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429385#issuecomment-3368576520
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-429385-to-release-25.05 origin/release-25.05
cd .worktree/backport-429385-to-release-25.05
git switch --create backport-429385-to-release-25.05
git cherry-pick -x 2a725ee8933aebd0492efb2cda91e3f5b7c41958
```
