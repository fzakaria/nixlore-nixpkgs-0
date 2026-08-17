From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sing-box: 1.13.18 -> 1.13.19
Date: Mon, 17 Aug 2026 22:56:22 +0000
Message-ID: <553632.c5321200313@nixpkgs.nixlore.dev>
In-Reply-To: <553632@nixpkgs.nixlore.dev>
References: <553632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553632#issuecomment-5321200313
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-553632-to-release-26.05 origin/release-26.05
cd .worktree/backport-553632-to-release-26.05
git switch --create backport-553632-to-release-26.05
git cherry-pick -x 41c9a5a4a1a4fe0e819638fcc0801726227e9d14
```
