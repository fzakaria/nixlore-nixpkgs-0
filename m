From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filebrowser: 2.63.14 -> 2.63.15
Date: Sun, 21 Jun 2026 10:46:37 +0000
Message-ID: <533743.c4761701793@nixpkgs.nixlore.dev>
In-Reply-To: <533743@nixpkgs.nixlore.dev>
References: <533743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533743#issuecomment-4761701793
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-533743-to-release-26.05 origin/release-26.05
cd .worktree/backport-533743-to-release-26.05
git switch --create backport-533743-to-release-26.05
git cherry-pick -x 4760cdbdf909cdd586303c18326c213e89e3aa50
```
