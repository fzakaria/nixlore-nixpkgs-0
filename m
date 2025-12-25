From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linkwarden: 2.13.1 -> 2.13.3
Date: Thu, 25 Dec 2025 16:59:00 +0000
Message-ID: <474085.c3691602910@nixpkgs.nixlore.dev>
In-Reply-To: <474085@nixpkgs.nixlore.dev>
References: <474085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474085#issuecomment-3691602910
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-474085-to-release-25.11 origin/release-25.11
cd .worktree/backport-474085-to-release-25.11
git switch --create backport-474085-to-release-25.11
git cherry-pick -x ea089b1968654cdda2d0ee05d5c9f01669fe6283
```
