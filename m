From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anda: 0.7.1 -> 0.7.3
Date: Sun, 12 Jul 2026 07:31:48 +0000
Message-ID: <540972.c4950384792@nixpkgs.nixlore.dev>
In-Reply-To: <540972@nixpkgs.nixlore.dev>
References: <540972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540972#issuecomment-4950384792
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-540972-to-release-26.05 origin/release-26.05
cd .worktree/backport-540972-to-release-26.05
git switch --create backport-540972-to-release-26.05
git cherry-pick -x 5049f771c0c3a6e919a6fb92f35d5977ea4ca5e0
```
