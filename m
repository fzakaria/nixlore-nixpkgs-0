From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kubernetes-validate: 1.35.0 -> 1.36.0
Date: Mon, 18 May 2026 16:16:48 +0000
Message-ID: <521561.c4479608195@nixpkgs.nixlore.dev>
In-Reply-To: <521561@nixpkgs.nixlore.dev>
References: <521561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521561#issuecomment-4479608195
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-521561-to-release-25.11 origin/release-25.11
cd .worktree/backport-521561-to-release-25.11
git switch --create backport-521561-to-release-25.11
git cherry-pick -x bf50ff4241d8eb75d212d7a977ae6d8d79ceeacd
```
