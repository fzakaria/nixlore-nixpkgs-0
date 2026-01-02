From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typos: 1.40.0 -> 1.40.1
Date: Fri, 02 Jan 2026 16:13:19 +0000
Message-ID: <475091.c3705701360@nixpkgs.nixlore.dev>
In-Reply-To: <475091@nixpkgs.nixlore.dev>
References: <475091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475091#issuecomment-3705701360
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-475091-to-release-25.11 origin/release-25.11
cd .worktree/backport-475091-to-release-25.11
git switch --create backport-475091-to-release-25.11
git cherry-pick -x 7c81484c67787eb9083db8c349370aea65dd89e4
```
