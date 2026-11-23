From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum: 4.8.3 -> 4.8.4
Date: Mon, 23 Nov 2026 08:49:09 +0000
Message-ID: <591969.c7095882222@nixpkgs.nixlore.dev>
In-Reply-To: <591969@nixpkgs.nixlore.dev>
References: <591969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591969#issuecomment-7095882222
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-591969-to-release-26.05 origin/release-26.05
cd .worktree/backport-591969-to-release-26.05
git switch --create backport-591969-to-release-26.05
git cherry-pick -x 409c97abf016828236d87f95e80821e58d36eb05
```
