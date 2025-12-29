From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine: 10.5.1 -> 10.6.0
Date: Mon, 29 Dec 2025 02:17:14 +0000
Message-ID: <474845.c3695273507@nixpkgs.nixlore.dev>
In-Reply-To: <474845@nixpkgs.nixlore.dev>
References: <474845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474845#issuecomment-3695273507
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-474845-to-release-25.11 origin/release-25.11
cd .worktree/backport-474845-to-release-25.11
git switch --create backport-474845-to-release-25.11
git cherry-pick -x e0ec2f2b509c746d03a338f8ac379a70b72b070f
```
