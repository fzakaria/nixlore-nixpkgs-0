From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: 35.0.4 -> 35.0.5
Date: Wed, 09 Dec 2026 17:05:50 +0000
Message-ID: <599825.c7559315014@nixpkgs.nixlore.dev>
In-Reply-To: <599825@nixpkgs.nixlore.dev>
References: <599825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599825#issuecomment-7559315014
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-599825-to-release-26.11 origin/release-26.11
cd .worktree/backport-599825-to-release-26.11
git switch --create backport-599825-to-release-26.11
git cherry-pick -x af05906d351c045e917312055d5c69a3c4dab993
```
