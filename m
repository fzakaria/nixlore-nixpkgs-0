From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: 1.0.70 -> 1.0.71
Date: Fri, 08 Aug 2025 12:36:58 +0000
Message-ID: <431864.c3167744097@nixpkgs.nixlore.dev>
In-Reply-To: <431864@nixpkgs.nixlore.dev>
References: <431864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431864#issuecomment-3167744097
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-431864-to-release-25.05 origin/release-25.05
cd .worktree/backport-431864-to-release-25.05
git switch --create backport-431864-to-release-25.05
git cherry-pick -x 5ec35586d9d592b353ced399665021f220c45e9a
```
