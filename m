From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mprisence: 1.2.13 -> 1.2.14
Date: Mon, 24 Nov 2025 16:35:51 +0000
Message-ID: <464492.c3571711082@nixpkgs.nixlore.dev>
In-Reply-To: <464492@nixpkgs.nixlore.dev>
References: <464492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464492#issuecomment-3571711082
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-464492-to-release-25.05 origin/release-25.05
cd .worktree/backport-464492-to-release-25.05
git switch --create backport-464492-to-release-25.05
git cherry-pick -x 943ed2631175b7d5ddfd983668522c8f10360081
```
