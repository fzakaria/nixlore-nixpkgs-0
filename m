From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nom: 3.3.0 -> 3.3.1
Date: Fri, 05 Jun 2026 10:16:44 +0000
Message-ID: <528190.c4630487133@nixpkgs.nixlore.dev>
In-Reply-To: <528190@nixpkgs.nixlore.dev>
References: <528190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528190#issuecomment-4630487133
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-528190-to-release-25.11 origin/release-25.11
cd .worktree/backport-528190-to-release-25.11
git switch --create backport-528190-to-release-25.11
git cherry-pick -x 107495bee85569c56e4ae660ecdd68cfaf83c496
```
