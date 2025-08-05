From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ansible: 11.7.0 -> 11.8.0
Date: Tue, 05 Aug 2025 08:51:55 +0000
Message-ID: <428104.c3154164377@nixpkgs.nixlore.dev>
In-Reply-To: <428104@nixpkgs.nixlore.dev>
References: <428104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428104#issuecomment-3154164377
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-428104-to-release-25.05 origin/release-25.05
cd .worktree/backport-428104-to-release-25.05
git switch --create backport-428104-to-release-25.05
git cherry-pick -x 2b2cc09e9437fb58d2f34df86ee73acc2163ef57
```
