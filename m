From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 1.25.2 -> 1.25.3
Date: Sat, 24 Oct 2026 09:06:27 +0000
Message-ID: <577902.c6382337972@nixpkgs.nixlore.dev>
In-Reply-To: <577902@nixpkgs.nixlore.dev>
References: <577902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577902#issuecomment-6382337972
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-577902-to-release-26.05 origin/release-26.05
cd .worktree/backport-577902-to-release-26.05
git switch --create backport-577902-to-release-26.05
git cherry-pick -x 6f204abed29f29f1fd496150d439353f112a9ce0
```
