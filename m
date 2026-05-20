From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutgen: 1.0.1 -> 1.1.1
Date: Wed, 20 May 2026 04:04:30 +0000
Message-ID: <520179.c4494399206@nixpkgs.nixlore.dev>
In-Reply-To: <520179@nixpkgs.nixlore.dev>
References: <520179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520179#issuecomment-4494399206
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-520179-to-release-25.11 origin/release-25.11
cd .worktree/backport-520179-to-release-25.11
git switch --create backport-520179-to-release-25.11
git cherry-pick -x e404b46c6db038c57b3c3300b31a40e81337de3b
```
