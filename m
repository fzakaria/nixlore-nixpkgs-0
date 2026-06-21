From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turn-rs: 4.1.2 -> 4.1.3
Date: Sun, 21 Jun 2026 17:22:29 +0000
Message-ID: <533788.c4762727256@nixpkgs.nixlore.dev>
In-Reply-To: <533788@nixpkgs.nixlore.dev>
References: <533788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533788#issuecomment-4762727256
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-533788-to-release-25.11 origin/release-25.11
cd .worktree/backport-533788-to-release-25.11
git switch --create backport-533788-to-release-25.11
git cherry-pick -x 13698e39a697bc9269e5447bee1a8284fbd84ed2
```
