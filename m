From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warpgate: 0.23.1 -> 0.23.4
Date: Fri, 15 May 2026 11:01:53 +0000
Message-ID: <520120.c4459198997@nixpkgs.nixlore.dev>
In-Reply-To: <520120@nixpkgs.nixlore.dev>
References: <520120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520120#issuecomment-4459198997
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-520120-to-release-25.11 origin/release-25.11
cd .worktree/backport-520120-to-release-25.11
git switch --create backport-520120-to-release-25.11
git cherry-pick -x a69e459d2b4eca23a2210a5e3026cb0b06189982
```
