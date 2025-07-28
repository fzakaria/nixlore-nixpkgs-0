From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nest-cli: 11.0.7 -> 11.0.8
Date: Mon, 28 Jul 2025 16:18:00 +0000
Message-ID: <429092.c3128003133@nixpkgs.nixlore.dev>
In-Reply-To: <429092@nixpkgs.nixlore.dev>
References: <429092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429092#issuecomment-3128003133
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-429092-to-release-25.05 origin/release-25.05
cd .worktree/backport-429092-to-release-25.05
git switch --create backport-429092-to-release-25.05
git cherry-pick -x 39ef8245811706fefc6a46c233d888ec1bb427b8
```
