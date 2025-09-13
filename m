From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sarasa-gothic: 1.0.32 -> 1.0.33
Date: Sat, 13 Sep 2025 17:09:59 +0000
Message-ID: <442625.c3288645784@nixpkgs.nixlore.dev>
In-Reply-To: <442625@nixpkgs.nixlore.dev>
References: <442625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442625#issuecomment-3288645784
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-442625-to-release-25.05 origin/release-25.05
cd .worktree/backport-442625-to-release-25.05
git switch --create backport-442625-to-release-25.05
git cherry-pick -x c421dc7aa3853bb28348c6dce1c1fd1e9475f141
```
