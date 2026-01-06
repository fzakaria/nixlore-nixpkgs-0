From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] direwolf-unstable: 1.8.1-unstable-2025-12-28 -> 1.8.1-unstable-2026-01-03
Date: Tue, 06 Jan 2026 08:38:00 +0000
Message-ID: <477035.c3713702809@nixpkgs.nixlore.dev>
In-Reply-To: <477035@nixpkgs.nixlore.dev>
References: <477035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477035#issuecomment-3713702809
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-477035-to-release-25.11 origin/release-25.11
cd .worktree/backport-477035-to-release-25.11
git switch --create backport-477035-to-release-25.11
git cherry-pick -x 95d2b730b4d66ef540b26b9d52b33f21f8226502
```
