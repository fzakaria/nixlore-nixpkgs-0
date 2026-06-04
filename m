From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm_10: 10.33.4 -> 10.34.0
Date: Thu, 04 Jun 2026 11:40:47 +0000
Message-ID: <525876.c4621797879@nixpkgs.nixlore.dev>
In-Reply-To: <525876@nixpkgs.nixlore.dev>
References: <525876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525876#issuecomment-4621797879
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-525876-to-release-25.11 origin/release-25.11
cd .worktree/backport-525876-to-release-25.11
git switch --create backport-525876-to-release-25.11
git cherry-pick -x 3a6107a40db5e37ec16c5f1df0ac312a445b0dbd
```
