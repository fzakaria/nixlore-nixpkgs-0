From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oggvideotools: unbreak on Darwin, add patches
Date: Sat, 20 Jun 2026 22:28:54 +0000
Message-ID: <533700.c4760172386@nixpkgs.nixlore.dev>
In-Reply-To: <533700@nixpkgs.nixlore.dev>
References: <533700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533700#issuecomment-4760172386
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-533700-to-release-26.05 origin/release-26.05
cd .worktree/backport-533700-to-release-26.05
git switch --create backport-533700-to-release-26.05
git cherry-pick -x bd063fbbeef4ad7f772fa937cc7e4b5b2bd76619
```
