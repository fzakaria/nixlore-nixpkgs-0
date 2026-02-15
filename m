From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xray: 26.1.13 -> 26.2.6
Date: Sun, 15 Feb 2026 17:06:04 +0000
Message-ID: <490676.c3904831604@nixpkgs.nixlore.dev>
In-Reply-To: <490676@nixpkgs.nixlore.dev>
References: <490676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490676#issuecomment-3904831604
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-490676-to-release-25.11 origin/release-25.11
cd .worktree/backport-490676-to-release-25.11
git switch --create backport-490676-to-release-25.11
git cherry-pick -x 5f2aeeea1e491996c3950df8eaf7232b1e05a429
```
