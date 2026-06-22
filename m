From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vg: 1.74.1 -> 1.75.0
Date: Mon, 22 Jun 2026 08:30:00 +0000
Message-ID: <534151.c4766370824@nixpkgs.nixlore.dev>
In-Reply-To: <534151@nixpkgs.nixlore.dev>
References: <534151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534151#issuecomment-4766370824
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-534151-to-release-26.05 origin/release-26.05
cd .worktree/backport-534151-to-release-26.05
git switch --create backport-534151-to-release-26.05
git cherry-pick -x 0f51627690fcca1419ee6e9067fac0071be13305
```
