From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: pnpm_10_29_2 -> pnpm_10
Date: Sat, 27 Jun 2026 05:10:23 +0000
Message-ID: <535818.c4815346814@nixpkgs.nixlore.dev>
In-Reply-To: <535818@nixpkgs.nixlore.dev>
References: <535818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535818#issuecomment-4815346814
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-535818-to-release-26.05 origin/release-26.05
cd .worktree/backport-535818-to-release-26.05
git switch --create backport-535818-to-release-26.05
git cherry-pick -x 0c3200c80e1c7604af593a82d6d9a9272f071024
```
