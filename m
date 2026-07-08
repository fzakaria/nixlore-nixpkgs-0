From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vikunja-desktop: pnpm_10_29_2 -> pnpm_10
Date: Wed, 08 Jul 2026 16:22:19 +0000
Message-ID: <537731.c4916913517@nixpkgs.nixlore.dev>
In-Reply-To: <537731@nixpkgs.nixlore.dev>
References: <537731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537731#issuecomment-4916913517
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-537731-to-release-26.05 origin/release-26.05
cd .worktree/backport-537731-to-release-26.05
git switch --create backport-537731-to-release-26.05
git cherry-pick -x 7bde67053f778a3e5f07b2892e5c282f15dea47a
```
