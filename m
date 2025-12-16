From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] build(deps): bump actions/upload-artifact from 5.0.0 to 6.0.0
Date: Tue, 16 Dec 2025 17:51:47 +0000
Message-ID: <471122.c3661729366@nixpkgs.nixlore.dev>
In-Reply-To: <471122@nixpkgs.nixlore.dev>
References: <471122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471122#issuecomment-3661729366
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-471122-to-release-25.11 origin/release-25.11
cd .worktree/backport-471122-to-release-25.11
git switch --create backport-471122-to-release-25.11
git cherry-pick -x c13ebe9aa508ed7a63f8fa7cabf928239228a209
```
