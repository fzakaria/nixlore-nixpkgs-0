From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeipa: 4.13.1 -> 4.13.7
Date: Wed, 02 Dec 2026 18:22:48 +0000
Message-ID: <596314.c7354479520@nixpkgs.nixlore.dev>
In-Reply-To: <596314@nixpkgs.nixlore.dev>
References: <596314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596314#issuecomment-7354479520
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-596314-to-release-26.05 origin/release-26.05
cd .worktree/backport-596314-to-release-26.05
git switch --create backport-596314-to-release-26.05
git cherry-pick -x 908910fdd27ba75574a0ed9ac2b107d2bde2495c
```
