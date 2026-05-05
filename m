From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vuetorrent: 2.32.1 -> 2.33.0
Date: Tue, 05 May 2026 16:45:46 +0000
Message-ID: <516754.c4381248542@nixpkgs.nixlore.dev>
In-Reply-To: <516754@nixpkgs.nixlore.dev>
References: <516754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516754#issuecomment-4381248542
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-516754-to-release-25.11 origin/release-25.11
cd .worktree/backport-516754-to-release-25.11
git switch --create backport-516754-to-release-25.11
git cherry-pick -x b6ff3879b577533020ff8311a7edb7523a694578
```
