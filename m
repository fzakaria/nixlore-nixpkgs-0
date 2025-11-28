From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eslint: 9.35.0 -> 9.39.1
Date: Fri, 28 Nov 2025 13:11:06 +0000
Message-ID: <463903.c3589298735@nixpkgs.nixlore.dev>
In-Reply-To: <463903@nixpkgs.nixlore.dev>
References: <463903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463903#issuecomment-3589298735
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-463903-to-release-25.05 origin/release-25.05
cd .worktree/backport-463903-to-release-25.05
git switch --create backport-463903-to-release-25.05
git cherry-pick -x 659f6079e4315adf8142b71eebaf8bcd12ebdf50
```
