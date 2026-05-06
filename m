From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magic-wormhole: 0.23.0 -> 0.24.0 (fixes CVE-2026-42448)
Date: Wed, 06 May 2026 11:33:07 +0000
Message-ID: <517222.c4387523186@nixpkgs.nixlore.dev>
In-Reply-To: <517222@nixpkgs.nixlore.dev>
References: <517222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517222#issuecomment-4387523186
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-517222-to-release-25.11 origin/release-25.11
cd .worktree/backport-517222-to-release-25.11
git switch --create backport-517222-to-release-25.11
git cherry-pick -x 2c1812385418a17cdf8b57737169d26a92706fbd
```
