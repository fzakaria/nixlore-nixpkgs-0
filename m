From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syft: 1.42.2 -> 1.42.3
Date: Sun, 29 Mar 2026 01:50:10 +0000
Message-ID: <504503.c4149211931@nixpkgs.nixlore.dev>
In-Reply-To: <504503@nixpkgs.nixlore.dev>
References: <504503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504503#issuecomment-4149211931
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-504503-to-release-25.11 origin/release-25.11
cd .worktree/backport-504503-to-release-25.11
git switch --create backport-504503-to-release-25.11
git cherry-pick -x 6f928a78684ed33b70e844b2aa767878e5215218
```
