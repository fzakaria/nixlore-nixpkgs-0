From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.composer: 2.8.5 -> 2.8.11, add completion, adopt
Date: Thu, 28 Aug 2025 22:00:03 +0000
Message-ID: <435943.c3235072844@nixpkgs.nixlore.dev>
In-Reply-To: <435943@nixpkgs.nixlore.dev>
References: <435943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435943#issuecomment-3235072844
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-435943-to-release-25.05 origin/release-25.05
cd .worktree/backport-435943-to-release-25.05
git switch --create backport-435943-to-release-25.05
git cherry-pick -x bd8420d9c5ab3b03f9892b6cc8c8771674573240
```
