From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netron: 9.0.9 -> 9.3.2
Date: Fri, 23 Oct 2026 14:19:47 +0000
Message-ID: <577261.c6367057830@nixpkgs.nixlore.dev>
In-Reply-To: <577261@nixpkgs.nixlore.dev>
References: <577261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577261#issuecomment-6367057830
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-577261-to-release-26.05 origin/release-26.05
cd .worktree/backport-577261-to-release-26.05
git switch --create backport-577261-to-release-26.05
git cherry-pick -x 82ac0f04b3ce58189bfe597dcbb7c3fdd287235e
```
