From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetype: 2.13.3 -> 2.14.2
Date: Wed, 11 Mar 2026 10:06:08 +0000
Message-ID: <496897.c4037997093@nixpkgs.nixlore.dev>
In-Reply-To: <496897@nixpkgs.nixlore.dev>
References: <496897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496897#issuecomment-4037997093
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-496897-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-496897-to-staging-25.11
git switch --create backport-496897-to-staging-25.11
git cherry-pick -x 9b23b183807fa0a1d553d22099ce035f82a776bd
```
