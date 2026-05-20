From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: 2.12.0 -> 2.13.0
Date: Wed, 20 May 2026 11:03:52 +0000
Message-ID: <522189.c4497691173@nixpkgs.nixlore.dev>
In-Reply-To: <522189@nixpkgs.nixlore.dev>
References: <522189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522189#issuecomment-4497691173
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-522189-to-release-25.11 origin/release-25.11
cd .worktree/backport-522189-to-release-25.11
git switch --create backport-522189-to-release-25.11
git cherry-pick -x 1123aac73767352994a521fc623fb747aff82ba3
```
