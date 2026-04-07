From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: 0.60.3 -> 0.61.1
Date: Tue, 07 Apr 2026 13:14:41 +0000
Message-ID: <505529.c4199219684@nixpkgs.nixlore.dev>
In-Reply-To: <505529@nixpkgs.nixlore.dev>
References: <505529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505529#issuecomment-4199219684
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-505529-to-release-25.11 origin/release-25.11
cd .worktree/backport-505529-to-release-25.11
git switch --create backport-505529-to-release-25.11
git cherry-pick -x 88faa7ae8e08f2d08eeef515d325014ab3da831d
```
