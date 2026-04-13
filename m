From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mas: 5.1.0 -> 6.0.1
Date: Mon, 13 Apr 2026 18:54:32 +0000
Message-ID: <506669.c4238858475@nixpkgs.nixlore.dev>
In-Reply-To: <506669@nixpkgs.nixlore.dev>
References: <506669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506669#issuecomment-4238858475
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-506669-to-release-25.11 origin/release-25.11
cd .worktree/backport-506669-to-release-25.11
git switch --create backport-506669-to-release-25.11
git cherry-pick -x 9b0399489bbc03136409b5ef11714939cadf68ab
```
