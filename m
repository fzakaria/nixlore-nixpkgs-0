From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] palp: enable building all dimensions and use package checks
Date: Thu, 26 Nov 2026 14:33:08 +0000
Message-ID: <592828.c7194982827@nixpkgs.nixlore.dev>
In-Reply-To: <592828@nixpkgs.nixlore.dev>
References: <592828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592828#issuecomment-7194982827
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-592828-to-release-26.11 origin/release-26.11
cd .worktree/backport-592828-to-release-26.11
git switch --create backport-592828-to-release-26.11
git cherry-pick -x d96a108d3116c2097734d757056e459059cd7515 45f1eef3cc685f375bcd3a93a472dd43539baddf e06d67d147923536caf6292b7616f8fb2e122bb6
```
