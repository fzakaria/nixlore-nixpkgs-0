From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.crypto{datahub,lyzer,parser}: 1.5.0 -> 1.6.1
Date: Thu, 05 Nov 2026 12:14:33 +0000
Message-ID: <583218.c6657718055@nixpkgs.nixlore.dev>
In-Reply-To: <583218@nixpkgs.nixlore.dev>
References: <583218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583218#issuecomment-6657718055
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-583218-to-release-26.05 origin/release-26.05
cd .worktree/backport-583218-to-release-26.05
git switch --create backport-583218-to-release-26.05
git cherry-pick -x 0aec4d24f92eb9f3dcb6b99035461a943c00cd03
```
