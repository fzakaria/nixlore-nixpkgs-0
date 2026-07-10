From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pijul: 1.0.0-beta.14 -> 1.0.0-beta.18
Date: Fri, 10 Jul 2026 10:19:04 +0000
Message-ID: <540048.c4934327228@nixpkgs.nixlore.dev>
In-Reply-To: <540048@nixpkgs.nixlore.dev>
References: <540048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540048#issuecomment-4934327228
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-540048-to-release-26.05 origin/release-26.05
cd .worktree/backport-540048-to-release-26.05
git switch --create backport-540048-to-release-26.05
git cherry-pick -x 2088290617775d1f6d3cd1bb154f6cf470e7942a
```
