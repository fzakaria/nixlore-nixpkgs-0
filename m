From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] limine: 9.4.0 -> 9.5.0, limine-install: fix profile enumeration
Date: Tue, 15 Jul 2025 08:19:56 +0000
Message-ID: <425159.c3072624997@nixpkgs.nixlore.dev>
In-Reply-To: <425159@nixpkgs.nixlore.dev>
References: <425159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425159#issuecomment-3072624997
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-425159-to-release-25.05 origin/release-25.05
cd .worktree/backport-425159-to-release-25.05
git switch --create backport-425159-to-release-25.05
git cherry-pick -x 3990bc30a30e7dd0cffe6288ab1eca6829ea79da 6baed48380f1f5b78ffd767b7694915a0a7d281d
```
