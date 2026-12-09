From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] karakeep: 0.35.0 -> 0.36.0
Date: Wed, 09 Dec 2026 16:45:18 +0000
Message-ID: <599055.c7558711668@nixpkgs.nixlore.dev>
In-Reply-To: <599055@nixpkgs.nixlore.dev>
References: <599055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599055#issuecomment-7558711668
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-599055-to-release-26.05 origin/release-26.05
cd .worktree/backport-599055-to-release-26.05
git switch --create backport-599055-to-release-26.05
git cherry-pick -x b27268cdc14933fbc4ec7196165cdc88bef6b1ce bc5abb68cb445c3d321f9171491924d9174752f9
```
