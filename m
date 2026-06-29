From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: remove hypersw
Date: Mon, 29 Jun 2026 05:25:12 +0000
Message-ID: <533704.c4829254865@nixpkgs.nixlore.dev>
In-Reply-To: <533704@nixpkgs.nixlore.dev>
References: <533704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533704#issuecomment-4829254865
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-533704-to-release-26.05 origin/release-26.05
cd .worktree/backport-533704-to-release-26.05
git switch --create backport-533704-to-release-26.05
git cherry-pick -x de520665f651a49ac6c56c831c1ba9fc6255aa63
```
