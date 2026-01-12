From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fetchPypi: stop inheriting format from the main package
Date: Mon, 12 Jan 2026 06:01:47 +0000
Message-ID: <477595.c3737004391@nixpkgs.nixlore.dev>
In-Reply-To: <477595@nixpkgs.nixlore.dev>
References: <477595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477595#issuecomment-3737004391
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-477595-to-release-25.11 origin/release-25.11
cd .worktree/backport-477595-to-release-25.11
git switch --create backport-477595-to-release-25.11
git cherry-pick -x c184bc4561f0587d64569d8c2b20407aabd17623
```
