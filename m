From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefly-iii: 6.4.8 -> 6.4.9
Date: Mon, 01 Dec 2025 06:47:05 +0000
Message-ID: <466732.c3594827796@nixpkgs.nixlore.dev>
In-Reply-To: <466732@nixpkgs.nixlore.dev>
References: <466732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466732#issuecomment-3594827796
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-466732-to-release-25.05 origin/release-25.05
cd .worktree/backport-466732-to-release-25.05
git switch --create backport-466732-to-release-25.05
git cherry-pick -x ba798dbb424ea36700acef0e73e9bf79329d507d
```
