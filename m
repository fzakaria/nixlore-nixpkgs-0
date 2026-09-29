From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: 1.18.1 -> 1.18.4
Date: Tue, 29 Sep 2026 03:08:26 +0000
Message-ID: <564674.c5882872183@nixpkgs.nixlore.dev>
In-Reply-To: <564674@nixpkgs.nixlore.dev>
References: <564674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564674#issuecomment-5882872183
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-564674-to-release-26.05 origin/release-26.05
cd .worktree/backport-564674-to-release-26.05
git switch --create backport-564674-to-release-26.05
git cherry-pick -x c886cadaa42f4d8a04442748d4ac88d475230c20
```
