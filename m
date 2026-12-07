From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver-bin: 26.2.5.2 -> 26.3.0
Date: Mon, 07 Dec 2026 16:57:47 +0000
Message-ID: <598391.c7489524845@nixpkgs.nixlore.dev>
In-Reply-To: <598391@nixpkgs.nixlore.dev>
References: <598391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598391#issuecomment-7489524845
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-598391-to-release-26.11 origin/release-26.11
cd .worktree/backport-598391-to-release-26.11
git switch --create backport-598391-to-release-26.11
git cherry-pick -x d9e580231ccc0b9e81a26425b4861e459e5d8912
```
