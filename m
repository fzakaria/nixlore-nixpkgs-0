From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-bin-unwrapped: 140.0.4-1 -> 141.0-1
Date: Thu, 31 Jul 2025 15:07:35 +0000
Message-ID: <429010.c3140338798@nixpkgs.nixlore.dev>
In-Reply-To: <429010@nixpkgs.nixlore.dev>
References: <429010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429010#issuecomment-3140338798
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-429010-to-release-25.05 origin/release-25.05
cd .worktree/backport-429010-to-release-25.05
git switch --create backport-429010-to-release-25.05
git cherry-pick -x cec204a74e8a7e7d419c69949b91caa09242fc1e
```
