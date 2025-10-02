From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 7.70.0 -> 7.72.1
Date: Thu, 02 Oct 2025 11:21:05 +0000
Message-ID: <446377.c3360672427@nixpkgs.nixlore.dev>
In-Reply-To: <446377@nixpkgs.nixlore.dev>
References: <446377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446377#issuecomment-3360672427
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-446377-to-release-25.05 origin/release-25.05
cd .worktree/backport-446377-to-release-25.05
git switch --create backport-446377-to-release-25.05
git cherry-pick -x 2554cc95eb619314ab0ecfb1a17d3cb52e60ba6d
```
