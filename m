From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm_*: add additional CVEs to vulnerable versions
Date: Sat, 11 Jul 2026 18:10:19 +0000
Message-ID: <540440.c4948228459@nixpkgs.nixlore.dev>
In-Reply-To: <540440@nixpkgs.nixlore.dev>
References: <540440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540440#issuecomment-4948228459
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-540440-to-release-26.05 origin/release-26.05
cd .worktree/backport-540440-to-release-26.05
git switch --create backport-540440-to-release-26.05
git cherry-pick -x 3e34104ae27798116650cf0f20e98d2b44a83336
```
