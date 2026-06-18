From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdemu-client: 3.3.0 -> 3.3.1
Date: Thu, 18 Jun 2026 18:18:34 +0000
Message-ID: <531863.c4744907444@nixpkgs.nixlore.dev>
In-Reply-To: <531863@nixpkgs.nixlore.dev>
References: <531863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531863#issuecomment-4744907444
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-531863-to-release-26.05 origin/release-26.05
cd .worktree/backport-531863-to-release-26.05
git switch --create backport-531863-to-release-26.05
git cherry-pick -x a93061ccc7789ec3fcf3866eec9ef01bbd211dc3
```
