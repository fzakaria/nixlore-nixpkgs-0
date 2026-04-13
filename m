From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgif: 0.5.2 -> 0.5.3
Date: Mon, 13 Apr 2026 17:19:04 +0000
Message-ID: <506982.c4238305135@nixpkgs.nixlore.dev>
In-Reply-To: <506982@nixpkgs.nixlore.dev>
References: <506982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506982#issuecomment-4238305135
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-506982-to-release-25.11 origin/release-25.11
cd .worktree/backport-506982-to-release-25.11
git switch --create backport-506982-to-release-25.11
git cherry-pick -x 0673bfc6dd11d66b7cf2ccb233f26a2c0fcd9288
```
