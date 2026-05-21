From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kyverno: 1.18.0 -> 1.18.1
Date: Thu, 21 May 2026 06:29:52 +0000
Message-ID: <521634.c4505397339@nixpkgs.nixlore.dev>
In-Reply-To: <521634@nixpkgs.nixlore.dev>
References: <521634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521634#issuecomment-4505397339
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-521634-to-release-25.11 origin/release-25.11
cd .worktree/backport-521634-to-release-25.11
git switch --create backport-521634-to-release-25.11
git cherry-pick -x 4fa5d4f9fac0b38452d7d677b622e5b1d49ff934
```
