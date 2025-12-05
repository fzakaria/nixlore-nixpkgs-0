From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netpeek: 0.2.5 -> 0.2.6
Date: Fri, 05 Dec 2025 21:49:48 +0000
Message-ID: <467896.c3618713241@nixpkgs.nixlore.dev>
In-Reply-To: <467896@nixpkgs.nixlore.dev>
References: <467896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467896#issuecomment-3618713241
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-467896-to-release-25.11 origin/release-25.11
cd .worktree/backport-467896-to-release-25.11
git switch --create backport-467896-to-release-25.11
git cherry-pick -x 2fc4cccf6f9ad07335a5e330eb4ea321a699fead
```
