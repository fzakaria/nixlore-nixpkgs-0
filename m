From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbox: 1.4.10 -> 1.4.11
Date: Mon, 29 Jun 2026 20:19:45 +0000
Message-ID: <536756.c4836672736@nixpkgs.nixlore.dev>
In-Reply-To: <536756@nixpkgs.nixlore.dev>
References: <536756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536756#issuecomment-4836672736
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-536756-to-release-26.05 origin/release-26.05
cd .worktree/backport-536756-to-release-26.05
git switch --create backport-536756-to-release-26.05
git cherry-pick -x f2324b92d53c0ee764431849809e1467e5175211
```
