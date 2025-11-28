From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm_10: 10.23.0 -> 10.24.0
Date: Fri, 28 Nov 2025 14:53:54 +0000
Message-ID: <465675.c3589618698@nixpkgs.nixlore.dev>
In-Reply-To: <465675@nixpkgs.nixlore.dev>
References: <465675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465675#issuecomment-3589618698
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-465675-to-release-25.05 origin/release-25.05
cd .worktree/backport-465675-to-release-25.05
git switch --create backport-465675-to-release-25.05
git cherry-pick -x 3c974f1b89ad1b3c0e6a2f54213532e32b4031d5
```
