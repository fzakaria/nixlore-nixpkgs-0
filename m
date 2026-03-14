From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siyuan: 3.5.9 -> 3.5.10
Date: Sat, 14 Mar 2026 15:51:55 +0000
Message-ID: <499368.c4060753403@nixpkgs.nixlore.dev>
In-Reply-To: <499368@nixpkgs.nixlore.dev>
References: <499368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499368#issuecomment-4060753403
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-499368-to-release-25.11 origin/release-25.11
cd .worktree/backport-499368-to-release-25.11
git switch --create backport-499368-to-release-25.11
git cherry-pick -x d6b51d04295a54b5ca34f36ce30aae26f6a514bb
```
