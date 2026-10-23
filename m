From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uptime-kuma: 2.5.6 -> 2.5.7
Date: Fri, 23 Oct 2026 17:06:54 +0000
Message-ID: <577706.c6370399514@nixpkgs.nixlore.dev>
In-Reply-To: <577706@nixpkgs.nixlore.dev>
References: <577706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577706#issuecomment-6370399514
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-577706-to-release-26.05 origin/release-26.05
cd .worktree/backport-577706-to-release-26.05
git switch --create backport-577706-to-release-26.05
git cherry-pick -x c80285f6eabdbf8525326a5456d8ae888ecda2f9
```
