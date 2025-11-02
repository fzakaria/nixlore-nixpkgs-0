From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloudPackages: update
Date: Sun, 02 Nov 2025 16:31:13 +0000
Message-ID: <457777.c3478087971@nixpkgs.nixlore.dev>
In-Reply-To: <457777@nixpkgs.nixlore.dev>
References: <457777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457777#issuecomment-3478087971
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-457777-to-release-25.05 origin/release-25.05
cd .worktree/backport-457777-to-release-25.05
git switch --create backport-457777-to-release-25.05
git cherry-pick -x 5444145fcee81ee239e34dcc874e54a958d13e97
```
