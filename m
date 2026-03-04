From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snipe-it: 8.3.7 -> 8.4.0
Date: Wed, 04 Mar 2026 08:51:44 +0000
Message-ID: <493711.c3996131959@nixpkgs.nixlore.dev>
In-Reply-To: <493711@nixpkgs.nixlore.dev>
References: <493711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493711#issuecomment-3996131959
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-493711-to-release-25.11 origin/release-25.11
cd .worktree/backport-493711-to-release-25.11
git switch --create backport-493711-to-release-25.11
git cherry-pick -x ef286d568fd8a10d38fa3173a22b9073d65c872b
```
