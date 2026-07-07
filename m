From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.bilibili-api-python: drop
Date: Tue, 07 Jul 2026 14:59:40 +0000
Message-ID: <539286.c4905210299@nixpkgs.nixlore.dev>
In-Reply-To: <539286@nixpkgs.nixlore.dev>
References: <539286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539286#issuecomment-4905210299
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-539286-to-release-26.05 origin/release-26.05
cd .worktree/backport-539286-to-release-26.05
git switch --create backport-539286-to-release-26.05
git cherry-pick -x 91a4f75f2035596a994cd4eada616129d86cc3e5
```
