From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tw: init at 0-unstable-2026-06-23
Date: Sun, 05 Jul 2026 14:27:29 +0000
Message-ID: <537035.c4886379024@nixpkgs.nixlore.dev>
In-Reply-To: <537035@nixpkgs.nixlore.dev>
References: <537035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537035#issuecomment-4886379024
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-537035-to-release-26.05 origin/release-26.05
cd .worktree/backport-537035-to-release-26.05
git switch --create backport-537035-to-release-26.05
git cherry-pick -x 4e5ec8423ee22dba82b01ca4fe4696a2059f9556 a7f2fc98cf6b5be2bf283b29245e0a8ac61b920f 8ea5e3ec1c2a922575fddb19b45c9b0ccad15327
```
