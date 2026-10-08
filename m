From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writefreely: 0.17.1 -> 0.17.2
Date: Thu, 08 Oct 2026 19:53:35 +0000
Message-ID: <551062.c6067881383@nixpkgs.nixlore.dev>
In-Reply-To: <551062@nixpkgs.nixlore.dev>
References: <551062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551062#issuecomment-6067881383
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-551062-to-release-26.05 origin/release-26.05
cd .worktree/backport-551062-to-release-26.05
git switch --create backport-551062-to-release-26.05
git cherry-pick -x cc90abbb84a3c38c2027b0774353a641460450cc
```
