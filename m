From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meshcentral: 1.1.50 -> 1.1.51
Date: Thu, 25 Sep 2025 20:22:03 +0000
Message-ID: <445896.c3335809306@nixpkgs.nixlore.dev>
In-Reply-To: <445896@nixpkgs.nixlore.dev>
References: <445896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445896#issuecomment-3335809306
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-445896-to-release-25.05 origin/release-25.05
cd .worktree/backport-445896-to-release-25.05
git switch --create backport-445896-to-release-25.05
git cherry-pick -x b4bfe4a9c6f5440355cfa2d2d362f661d0845eca
```
