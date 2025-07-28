From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] changie: 1.22.0 -> 1.22.1
Date: Mon, 28 Jul 2025 06:17:58 +0000
Message-ID: <428925.c3125696786@nixpkgs.nixlore.dev>
In-Reply-To: <428925@nixpkgs.nixlore.dev>
References: <428925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428925#issuecomment-3125696786
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-428925-to-release-25.05 origin/release-25.05
cd .worktree/backport-428925-to-release-25.05
git switch --create backport-428925-to-release-25.05
git cherry-pick -x 9086fc179a63b8b3fefb3ddeb08b5397ee7b2bcf
```
