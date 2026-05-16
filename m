From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongodb-7_0: 7.0.32 -> 7.0.34
Date: Sat, 16 May 2026 21:08:30 +0000
Message-ID: <520977.c4468129333@nixpkgs.nixlore.dev>
In-Reply-To: <520977@nixpkgs.nixlore.dev>
References: <520977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520977#issuecomment-4468129333
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-520977-to-release-25.11 origin/release-25.11
cd .worktree/backport-520977-to-release-25.11
git switch --create backport-520977-to-release-25.11
git cherry-pick -x 054666879ee08787e67beb9dbbafb82ca950b495
```
