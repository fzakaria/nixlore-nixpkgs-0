From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/bot: set "merge-bot eligible" label
Date: Sat, 01 Nov 2025 17:40:01 +0000
Message-ID: <451312.c3476616868@nixpkgs.nixlore.dev>
In-Reply-To: <451312@nixpkgs.nixlore.dev>
References: <451312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451312#issuecomment-3476616868
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-451312-to-release-25.05 origin/release-25.05
cd .worktree/backport-451312-to-release-25.05
git switch --create backport-451312-to-release-25.05
git cherry-pick -x 00e7b934fb10ba7a3f57481586da52cc712317df
```
