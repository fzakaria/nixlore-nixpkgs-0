From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zapret: 72.3 -> 72.4
Date: Sat, 13 Dec 2025 19:49:25 +0000
Message-ID: <470524.c3649750122@nixpkgs.nixlore.dev>
In-Reply-To: <470524@nixpkgs.nixlore.dev>
References: <470524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470524#issuecomment-3649750122
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-470524-to-release-25.11 origin/release-25.11
cd .worktree/backport-470524-to-release-25.11
git switch --create backport-470524-to-release-25.11
git cherry-pick -x 389056eb266dd7572482a9bd852981ac89987da1
```
