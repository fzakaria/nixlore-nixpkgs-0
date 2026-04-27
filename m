From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: move to by-name
Date: Mon, 27 Apr 2026 22:40:00 +0000
Message-ID: <513355.c4330981277@nixpkgs.nixlore.dev>
In-Reply-To: <513355@nixpkgs.nixlore.dev>
References: <513355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513355#issuecomment-4330981277
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-513355-to-release-25.11 origin/release-25.11
cd .worktree/backport-513355-to-release-25.11
git switch --create backport-513355-to-release-25.11
git cherry-pick -x c9e6cd244e50f67d2644de7b254fb9208af8724e
```
