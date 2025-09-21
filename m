From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: fix obj being copied to output
Date: Sun, 21 Sep 2025 00:58:03 +0000
Message-ID: <444385.c3315408257@nixpkgs.nixlore.dev>
In-Reply-To: <444385@nixpkgs.nixlore.dev>
References: <444385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444385#issuecomment-3315408257
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-444385-to-release-25.05 origin/release-25.05
cd .worktree/backport-444385-to-release-25.05
git switch --create backport-444385-to-release-25.05
git cherry-pick -x 67eb0f0494e5996fa405ff96d6819ffc95a6cec2
```
