From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tailscale: add philiptaron as maintainer
Date: Thu, 21 Aug 2025 15:39:17 +0000
Message-ID: <435405.c3211141158@nixpkgs.nixlore.dev>
In-Reply-To: <435405@nixpkgs.nixlore.dev>
References: <435405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435405#issuecomment-3211141158
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-435405-to-release-25.05 origin/release-25.05
cd .worktree/backport-435405-to-release-25.05
git switch --create backport-435405-to-release-25.05
git cherry-pick -x 92d3296cb603418f889523152a09f3925a6ca0b7 45a869267bfa242b3439c840ca44f79543cc1912
```
