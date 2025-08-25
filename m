From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulnix: 1.11.0 -> 1.12.0
Date: Mon, 25 Aug 2025 19:40:01 +0000
Message-ID: <435821.c3221514543@nixpkgs.nixlore.dev>
In-Reply-To: <435821@nixpkgs.nixlore.dev>
References: <435821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435821#issuecomment-3221514543
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-435821-to-release-25.05 origin/release-25.05
cd .worktree/backport-435821-to-release-25.05
git switch --create backport-435821-to-release-25.05
git cherry-pick -x 9de2b9fddb16f73411bba341324eaa33d738d17e
```
