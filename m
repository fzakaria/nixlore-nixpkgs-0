From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: 8.0.4033.34 -> 8.0.4033.42
Date: Thu, 04 Jun 2026 16:24:47 +0000
Message-ID: <527997.c4624110833@nixpkgs.nixlore.dev>
In-Reply-To: <527997@nixpkgs.nixlore.dev>
References: <527997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527997#issuecomment-4624110833
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-527997-to-release-25.11 origin/release-25.11
cd .worktree/backport-527997-to-release-25.11
git switch --create backport-527997-to-release-25.11
git cherry-pick -x 24d2bb0745902a5a4dfce935be45f286bc4dd5a6
```
