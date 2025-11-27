From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: 0.0.115 -> 0.0.116
Date: Thu, 27 Nov 2025 09:52:38 +0000
Message-ID: <465541.c3585002362@nixpkgs.nixlore.dev>
In-Reply-To: <465541@nixpkgs.nixlore.dev>
References: <465541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465541#issuecomment-3585002362
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-465541-to-release-25.05 origin/release-25.05
cd .worktree/backport-465541-to-release-25.05
git switch --create backport-465541-to-release-25.05
git cherry-pick -x ac8fb25664898517aa5c1c36b8297c83dd556c42
```
