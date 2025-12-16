From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] build(deps): bump korthout/backport-action from 3.4.1 to 4.0.0
Date: Tue, 16 Dec 2025 18:20:02 +0000
Message-ID: <471418.c3661829128@nixpkgs.nixlore.dev>
In-Reply-To: <471418@nixpkgs.nixlore.dev>
References: <471418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471418#issuecomment-3661829128
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-471418-to-release-25.11 origin/release-25.11
cd .worktree/backport-471418-to-release-25.11
git switch --create backport-471418-to-release-25.11
git cherry-pick -x d628d622fb20ce79ce083224cd27bc3c3ce29c9d
```
