From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nh-unwrapped: modernize
Date: Wed, 29 Jul 2026 21:01:01 +0000
Message-ID: <546981.c5123329893@nixpkgs.nixlore.dev>
In-Reply-To: <546981@nixpkgs.nixlore.dev>
References: <546981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546981#issuecomment-5123329893
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-546981-to-release-26.05 origin/release-26.05
cd .worktree/backport-546981-to-release-26.05
git switch --create backport-546981-to-release-26.05
git cherry-pick -x 2d21feef0e91d02453178a00cb5de9faace0396a
```
