From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypdf: 6.19.0 -> 6.20.1
Date: Tue, 13 Oct 2026 16:13:41 +0000
Message-ID: <572925.c6149952691@nixpkgs.nixlore.dev>
In-Reply-To: <572925@nixpkgs.nixlore.dev>
References: <572925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572925#issuecomment-6149952691
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-572925-to-release-26.05 origin/release-26.05
cd .worktree/backport-572925-to-release-26.05
git switch --create backport-572925-to-release-26.05
git cherry-pick -x 73115402515e073f09c387ecdb7db5b4cb36b56a
```
