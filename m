From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode: 1.103.2 -> 1.104.0, vscodium: 1.103.25610 -> 1.104.06114
Date: Fri, 12 Sep 2025 19:12:48 +0000
Message-ID: <442201.c3286537093@nixpkgs.nixlore.dev>
In-Reply-To: <442201@nixpkgs.nixlore.dev>
References: <442201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442201#issuecomment-3286537093
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-442201-to-release-25.05 origin/release-25.05
cd .worktree/backport-442201-to-release-25.05
git switch --create backport-442201-to-release-25.05
git cherry-pick -x 8dc21da9a7fc7a80d56f54d7d039c01bfe667ff0 7d32e9b5ca2c5071fe61467cfd30becb95d83f61
```
