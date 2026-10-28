From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tailscale: 1.104.2 -> 1.104.4
Date: Wed, 28 Oct 2026 12:36:43 +0000
Message-ID: <579890.c6469151507@nixpkgs.nixlore.dev>
In-Reply-To: <579890@nixpkgs.nixlore.dev>
References: <579890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579890#issuecomment-6469151507
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-579890-to-release-26.05 origin/release-26.05
cd .worktree/backport-579890-to-release-26.05
git switch --create backport-579890-to-release-26.05
git cherry-pick -x 8354ded2618f22c6e9a2e504a2955e8ddd90f515 c766862f70d4a909bfc78b09ff970ebf19906f0b
```
