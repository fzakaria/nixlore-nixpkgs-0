From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-server: 25.5.2 -> 26.6.0
Date: Wed, 10 Jun 2026 01:46:03 +0000
Message-ID: <527050.c4665700785@nixpkgs.nixlore.dev>
In-Reply-To: <527050@nixpkgs.nixlore.dev>
References: <527050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527050#issuecomment-4665700785
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-527050-to-release-25.11 origin/release-25.11
cd .worktree/backport-527050-to-release-25.11
git switch --create backport-527050-to-release-25.11
git cherry-pick -x 3a131850ec628df285af037b5bd0ee16bf12d3df
```
