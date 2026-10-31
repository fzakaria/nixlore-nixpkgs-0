From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: 2.7.12 -> 2.8.0
Date: Sat, 31 Oct 2026 03:09:10 +0000
Message-ID: <577117.c6538218278@nixpkgs.nixlore.dev>
In-Reply-To: <577117@nixpkgs.nixlore.dev>
References: <577117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577117#issuecomment-6538218278
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-577117-to-release-26.05 origin/release-26.05
cd .worktree/backport-577117-to-release-26.05
git switch --create backport-577117-to-release-26.05
git cherry-pick -x a3c3816426672bd4c089d41a207201ab2c91d0a5
```
