From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lockbook-desktop: 26.1.31 -> 26.3.22
Date: Tue, 07 Apr 2026 13:51:49 +0000
Message-ID: <507012.c4199472038@nixpkgs.nixlore.dev>
In-Reply-To: <507012@nixpkgs.nixlore.dev>
References: <507012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507012#issuecomment-4199472038
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-507012-to-release-25.11 origin/release-25.11
cd .worktree/backport-507012-to-release-25.11
git switch --create backport-507012-to-release-25.11
git cherry-pick -x 240dcfe4e2269299c6565bb1cc8babdce5ccdd43
```
