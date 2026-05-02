From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] woodpecker-pipeline-transform: 0.2.0 -> 0.3.0
Date: Sat, 02 May 2026 20:36:55 +0000
Message-ID: <515931.c4364673039@nixpkgs.nixlore.dev>
In-Reply-To: <515931@nixpkgs.nixlore.dev>
References: <515931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515931#issuecomment-4364673039
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-515931-to-release-25.11 origin/release-25.11
cd .worktree/backport-515931-to-release-25.11
git switch --create backport-515931-to-release-25.11
git cherry-pick -x 4b3ff4e4c3ff9547a06cfd035a1b0b4e792c4306
```
