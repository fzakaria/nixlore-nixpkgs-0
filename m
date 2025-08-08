From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veilid: 0.4.7 -> 0.4.8
Date: Fri, 08 Aug 2025 15:53:05 +0000
Message-ID: <431860.c3168375811@nixpkgs.nixlore.dev>
In-Reply-To: <431860@nixpkgs.nixlore.dev>
References: <431860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431860#issuecomment-3168375811
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-431860-to-release-25.05 origin/release-25.05
cd .worktree/backport-431860-to-release-25.05
git switch --create backport-431860-to-release-25.05
git cherry-pick -x 42d99ca2cd5e502b36974b8ccdd62122ced805d0
```
