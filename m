From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockpit: 367 -> 368
Date: Sun, 27 Sep 2026 11:32:29 +0000
Message-ID: <567437.c5855446721@nixpkgs.nixlore.dev>
In-Reply-To: <567437@nixpkgs.nixlore.dev>
References: <567437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567437#issuecomment-5855446721
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-567437-to-release-26.05 origin/release-26.05
cd .worktree/backport-567437-to-release-26.05
git switch --create backport-567437-to-release-26.05
git cherry-pick -x 62e7db8d71b46585019abbc0ee51b30a5f27b24c
```
