From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lrzip: 0.651 -> 0.660
Date: Mon, 23 Mar 2026 08:03:51 +0000
Message-ID: <494823.c4108696365@nixpkgs.nixlore.dev>
In-Reply-To: <494823@nixpkgs.nixlore.dev>
References: <494823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494823#issuecomment-4108696365
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-494823-to-release-25.11 origin/release-25.11
cd .worktree/backport-494823-to-release-25.11
git switch --create backport-494823-to-release-25.11
git cherry-pick -x 8d8c48a7b72e9150795d56def9fa48bf95bb1f9d
```
