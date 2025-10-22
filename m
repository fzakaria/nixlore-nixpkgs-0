From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cachix: 1.7.9 -> 1.9.1
Date: Wed, 22 Oct 2025 16:11:19 +0000
Message-ID: <454178.c3433180480@nixpkgs.nixlore.dev>
In-Reply-To: <454178@nixpkgs.nixlore.dev>
References: <454178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454178#issuecomment-3433180480
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-454178-to-release-25.05 origin/release-25.05
cd .worktree/backport-454178-to-release-25.05
git switch --create backport-454178-to-release-25.05
git cherry-pick -x 1d1668a995abb6ea578c8f3c70f8e5d3618fc94d dd7d99efa9cbc19260910a288708f683385c9f86
```
