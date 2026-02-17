From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wagtail: 7.2.1 -> 7.2.2
Date: Tue, 17 Feb 2026 22:50:59 +0000
Message-ID: <491522.c3917484951@nixpkgs.nixlore.dev>
In-Reply-To: <491522@nixpkgs.nixlore.dev>
References: <491522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491522#issuecomment-3917484951
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-491522-to-release-25.11 origin/release-25.11
cd .worktree/backport-491522-to-release-25.11
git switch --create backport-491522-to-release-25.11
git cherry-pick -x 783705810b7990801da23a00555fdf49d2a24214
```
