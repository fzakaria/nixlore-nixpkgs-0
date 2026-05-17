From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sogo: 5.12.7 -> 5.12.8
Date: Sun, 17 May 2026 08:57:08 +0000
Message-ID: <519616.c4470019572@nixpkgs.nixlore.dev>
In-Reply-To: <519616@nixpkgs.nixlore.dev>
References: <519616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519616#issuecomment-4470019572
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-519616-to-release-25.11 origin/release-25.11
cd .worktree/backport-519616-to-release-25.11
git switch --create backport-519616-to-release-25.11
git cherry-pick -x 6059be87c3e968d6cfe7f894d91cf5a71febf5dc
```
