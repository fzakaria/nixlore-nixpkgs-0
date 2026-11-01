From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eigenwallet: 4.13.3 -> 4.16.1
Date: Sun, 01 Nov 2026 18:03:34 +0000
Message-ID: <569674.c6561779171@nixpkgs.nixlore.dev>
In-Reply-To: <569674@nixpkgs.nixlore.dev>
References: <569674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569674#issuecomment-6561779171
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-569674-to-release-26.05 origin/release-26.05
cd .worktree/backport-569674-to-release-26.05
git switch --create backport-569674-to-release-26.05
git cherry-pick -x 3767fd007543cd7e3af69b12910c3034fb6eec9e
```
