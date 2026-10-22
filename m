From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shogihome: unpin electron version
Date: Thu, 22 Oct 2026 21:13:55 +0000
Message-ID: <576803.c6351451733@nixpkgs.nixlore.dev>
In-Reply-To: <576803@nixpkgs.nixlore.dev>
References: <576803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576803#issuecomment-6351451733
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-576803-to-release-26.05 origin/release-26.05
cd .worktree/backport-576803-to-release-26.05
git switch --create backport-576803-to-release-26.05
git cherry-pick -x bf0793d5a1b88f23f10a37158d328ebc8cde6c21
```
