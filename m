From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchFrom{Forgejo,Codeberg}: init, treewide: fetchFromGitea -> fetchFromCodeberg, docs
Date: Sun, 08 Feb 2026 01:25:41 +0000
Message-ID: <483216.c3865894190@nixpkgs.nixlore.dev>
In-Reply-To: <483216@nixpkgs.nixlore.dev>
References: <483216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483216#issuecomment-3865894190
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-483216-to-release-25.11 origin/release-25.11
cd .worktree/backport-483216-to-release-25.11
git switch --create backport-483216-to-release-25.11
git cherry-pick -x dcc52f0124398d37e1c10c5778dcbfa6ac3433dc adf7a4850b7d89c0658bdae2daff9680832680a7 a1c9639328fb90f894a726d6bca0896fab878b36 3562403503f705f700bcbd9b1c1bae1c6641f519
```
