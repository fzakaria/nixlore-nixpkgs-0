From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxcd-operator-mcp: 0.58.0 -> 0.58.1
Date: Thu, 27 Aug 2026 18:27:11 +0000
Message-ID: <557006.c5443495258@nixpkgs.nixlore.dev>
In-Reply-To: <557006@nixpkgs.nixlore.dev>
References: <557006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557006#issuecomment-5443495258
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-557006-to-release-26.05 origin/release-26.05
cd .worktree/backport-557006-to-release-26.05
git switch --create backport-557006-to-release-26.05
git cherry-pick -x 49c7875dacdd1671d48230d8ff182b0f3f55371c
```
