From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint: 0.50.1 -> 0.50.2
Date: Fri, 26 Sep 2025 08:13:36 +0000
Message-ID: <442813.c3337290948@nixpkgs.nixlore.dev>
In-Reply-To: <442813@nixpkgs.nixlore.dev>
References: <442813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442813#issuecomment-3337290948
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-442813-to-release-25.05 origin/release-25.05
cd .worktree/backport-442813-to-release-25.05
git switch --create backport-442813-to-release-25.05
git cherry-pick -x 3f633d61c8e601a3c2cf711c4f7f2a6d651d4c04
```
