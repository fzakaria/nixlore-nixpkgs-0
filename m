From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magma: fix cuda 13 compatibility
Date: Thu, 05 Feb 2026 02:11:07 +0000
Message-ID: <487064.c3850681738@nixpkgs.nixlore.dev>
In-Reply-To: <487064@nixpkgs.nixlore.dev>
References: <487064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487064#issuecomment-3850681738
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-487064-to-release-25.11 origin/release-25.11
cd .worktree/backport-487064-to-release-25.11
git switch --create backport-487064-to-release-25.11
git cherry-pick -x 81cb7e1d328d591a75d3207b2cc289a1c080788d
```
