From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.weconnect: relax requests
Date: Wed, 06 May 2026 06:01:21 +0000
Message-ID: <515801.c4385508293@nixpkgs.nixlore.dev>
In-Reply-To: <515801@nixpkgs.nixlore.dev>
References: <515801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515801#issuecomment-4385508293
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-515801-to-release-25.11 origin/release-25.11
cd .worktree/backport-515801-to-release-25.11
git switch --create backport-515801-to-release-25.11
git cherry-pick -x 26b4198f611d4d878169b59af865ed9528314ea3 44c58be52cdb0af04a2ce155e43631c8faaed1ec ce137c95851fb998e5495db066746390db0df50a
```
