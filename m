From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redis: 8.2.3 -> 8.6.3, adopt
Date: Wed, 06 May 2026 23:41:46 +0000
Message-ID: <508449.c4392998707@nixpkgs.nixlore.dev>
In-Reply-To: <508449@nixpkgs.nixlore.dev>
References: <508449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508449#issuecomment-4392998707
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-508449-to-release-25.11 origin/release-25.11
cd .worktree/backport-508449-to-release-25.11
git switch --create backport-508449-to-release-25.11
git cherry-pick -x e881d01587ad801fd3e09e163e23609ba913ee0d 2a9dd84dc1a504c123c260cc8c582dccf488ff01
```
