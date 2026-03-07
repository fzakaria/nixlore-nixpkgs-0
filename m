From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dbt-common: 1.37.2-unstable-2026-02-16 -> 1.37.3-unstable-2026-03-02
Date: Sat, 07 Mar 2026 19:15:52 +0000
Message-ID: <497083.c4017152152@nixpkgs.nixlore.dev>
In-Reply-To: <497083@nixpkgs.nixlore.dev>
References: <497083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497083#issuecomment-4017152152
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-497083-to-release-25.11 origin/release-25.11
cd .worktree/backport-497083-to-release-25.11
git switch --create backport-497083-to-release-25.11
git cherry-pick -x 5471d921f98b34afeebfa09f9599c86300272077
```
