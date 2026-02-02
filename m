From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fleet: set __darwinAllowLocalNetworking
Date: Mon, 02 Feb 2026 10:15:21 +0000
Message-ID: <486053.c3834198100@nixpkgs.nixlore.dev>
In-Reply-To: <486053@nixpkgs.nixlore.dev>
References: <486053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486053#issuecomment-3834198100
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-486053-to-release-25.11 origin/release-25.11
cd .worktree/backport-486053-to-release-25.11
git switch --create backport-486053-to-release-25.11
git cherry-pick -x c67a98a949332f7eee3de83aa17dd0ff46fec91c
```
