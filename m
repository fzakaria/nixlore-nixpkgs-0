From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-fast-build: 1.3.0 -> 1.4.0
Date: Tue, 21 Apr 2026 14:18:36 +0000
Message-ID: <501027.c4289259378@nixpkgs.nixlore.dev>
In-Reply-To: <501027@nixpkgs.nixlore.dev>
References: <501027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501027#issuecomment-4289259378
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-501027-to-release-25.11 origin/release-25.11
cd .worktree/backport-501027-to-release-25.11
git switch --create backport-501027-to-release-25.11
git cherry-pick -x 87040a68a0c3884db118cc33e8b16e6ab2831285
```
