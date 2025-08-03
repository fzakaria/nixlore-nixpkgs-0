From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/freshrss: fix loading extensions' static content
Date: Sun, 03 Aug 2025 19:40:21 +0000
Message-ID: <430651.c3148655980@nixpkgs.nixlore.dev>
In-Reply-To: <430651@nixpkgs.nixlore.dev>
References: <430651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430651#issuecomment-3148655980
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-430651-to-release-25.05 origin/release-25.05
cd .worktree/backport-430651-to-release-25.05
git switch --create backport-430651-to-release-25.05
git cherry-pick -x 637fc3652907625f645a297dcbcb004d7e8f551b
```
