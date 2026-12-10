From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypdf: 7.2.0 -> 7.3.1
Date: Thu, 10 Dec 2026 19:31:52 +0000
Message-ID: <599485.c7597941840@nixpkgs.nixlore.dev>
In-Reply-To: <599485@nixpkgs.nixlore.dev>
References: <599485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599485#issuecomment-7597941840
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-599485-to-release-26.05 origin/release-26.05
cd .worktree/backport-599485-to-release-26.05
git switch --create backport-599485-to-release-26.05
git cherry-pick -x 648c2be9b2e574147e6073adde14d57006f27f03
```
