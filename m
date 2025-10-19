From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lixPackageSets.git: 2.94.0-pre-20251010_53d172a30838 -> 2.94.0-pre-20251018_6e2edbff930d
Date: Sun, 19 Oct 2025 12:59:21 +0000
Message-ID: <453197.c3419648575@nixpkgs.nixlore.dev>
In-Reply-To: <453197@nixpkgs.nixlore.dev>
References: <453197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453197#issuecomment-3419648575
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-453197-to-release-25.05 origin/release-25.05
cd .worktree/backport-453197-to-release-25.05
git switch --create backport-453197-to-release-25.05
git cherry-pick -x 1820223fa7ea550f16e7d2a51852035a4809783d
```
