From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: remove X-XSS-Protection
Date: Mon, 01 Sep 2025 20:52:01 +0000
Message-ID: <438799.c3243239531@nixpkgs.nixlore.dev>
In-Reply-To: <438799@nixpkgs.nixlore.dev>
References: <438799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438799#issuecomment-3243239531
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-438799-to-release-25.05 origin/release-25.05
cd .worktree/backport-438799-to-release-25.05
git switch --create backport-438799-to-release-25.05
git cherry-pick -x 06c99c29c95b33260b3513adfaa7c0c144d00a56
```
