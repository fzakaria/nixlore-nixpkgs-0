From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb-connector-java: 3.5.10 -> 3.5.11
Date: Sat, 31 Oct 2026 23:45:19 +0000
Message-ID: <580902.c6550736299@nixpkgs.nixlore.dev>
In-Reply-To: <580902@nixpkgs.nixlore.dev>
References: <580902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580902#issuecomment-6550736299
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-580902-to-release-26.05 origin/release-26.05
cd .worktree/backport-580902-to-release-26.05
git switch --create backport-580902-to-release-26.05
git cherry-pick -x fe8889c08e1256a38488ea815e8e4a8b61798409
```
