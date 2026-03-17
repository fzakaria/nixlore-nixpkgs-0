From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modrinth-app-unwrapped: 0.10.30 -> 0.12.4
Date: Tue, 17 Mar 2026 15:48:43 +0000
Message-ID: <496103.c4076006587@nixpkgs.nixlore.dev>
In-Reply-To: <496103@nixpkgs.nixlore.dev>
References: <496103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496103#issuecomment-4076006587
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-496103-to-release-25.11 origin/release-25.11
cd .worktree/backport-496103-to-release-25.11
git switch --create backport-496103-to-release-25.11
git cherry-pick -x 96c93b1253b98caaebbad95fe97b2833310f435c
```
