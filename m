From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gridcoin-research: 5.4.9.0 -> 5.5.0.0
Date: Sun, 03 May 2026 14:00:56 +0000
Message-ID: <506438.c4366340987@nixpkgs.nixlore.dev>
In-Reply-To: <506438@nixpkgs.nixlore.dev>
References: <506438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506438#issuecomment-4366340987
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-506438-to-release-25.11 origin/release-25.11
cd .worktree/backport-506438-to-release-25.11
git switch --create backport-506438-to-release-25.11
git cherry-pick -x 6d61004e4dced6d1a1a636841f742a5711f6512f f6498328fca8e048bc57116bb670d56f9fc855e5
```
