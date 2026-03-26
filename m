From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] assetripper: 1.3.10 -> 1.3.12
Date: Thu, 26 Mar 2026 15:28:30 +0000
Message-ID: <500114.c4135971920@nixpkgs.nixlore.dev>
In-Reply-To: <500114@nixpkgs.nixlore.dev>
References: <500114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500114#issuecomment-4135971920
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-500114-to-release-25.11 origin/release-25.11
cd .worktree/backport-500114-to-release-25.11
git switch --create backport-500114-to-release-25.11
git cherry-pick -x 46b409f34cb4be05d1faa1468481fbda3def434c
```
