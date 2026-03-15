From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adguardhome: 0.107.71 -> 0.107.73
Date: Sun, 15 Mar 2026 17:25:40 +0000
Message-ID: <498634.c4063453780@nixpkgs.nixlore.dev>
In-Reply-To: <498634@nixpkgs.nixlore.dev>
References: <498634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498634#issuecomment-4063453780
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-498634-to-release-25.11 origin/release-25.11
cd .worktree/backport-498634-to-release-25.11
git switch --create backport-498634-to-release-25.11
git cherry-pick -x 9e1cc056207e0d6ca2eb9222f60065fa6680b810
```
