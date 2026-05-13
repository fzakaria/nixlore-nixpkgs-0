From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams-for-linux: 2.8.1 -> 2.9.0
Date: Wed, 13 May 2026 03:37:09 +0000
Message-ID: <517429.c4436935128@nixpkgs.nixlore.dev>
In-Reply-To: <517429@nixpkgs.nixlore.dev>
References: <517429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517429#issuecomment-4436935128
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-517429-to-release-25.11 origin/release-25.11
cd .worktree/backport-517429-to-release-25.11
git switch --create backport-517429-to-release-25.11
git cherry-pick -x 0f857ff930674beaed29b7c1cba597b1278b209b
```
