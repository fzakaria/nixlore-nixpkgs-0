From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inventree: 1.3.0 -> 1.3.3
Date: Mon, 08 Jun 2026 09:00:28 +0000
Message-ID: <528994.c4647002780@nixpkgs.nixlore.dev>
In-Reply-To: <528994@nixpkgs.nixlore.dev>
References: <528994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528994#issuecomment-4647002780
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-528994-to-release-26.05 origin/release-26.05
cd .worktree/backport-528994-to-release-26.05
git switch --create backport-528994-to-release-26.05
git cherry-pick -x 1bde1ef100af9c5586ad3292b6328cb4be7e2a3b
```
