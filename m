From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vesktop: 1.5.7 -> 1.5.8
Date: Tue, 15 Jul 2025 06:05:43 +0000
Message-ID: <425067.c3072108110@nixpkgs.nixlore.dev>
In-Reply-To: <425067@nixpkgs.nixlore.dev>
References: <425067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425067#issuecomment-3072108110
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-425067-to-release-25.05 origin/release-25.05
cd .worktree/backport-425067-to-release-25.05
git switch --create backport-425067-to-release-25.05
git cherry-pick -x fd27151c1e098faa7838bd569f6e5b5681b11ccf
```
