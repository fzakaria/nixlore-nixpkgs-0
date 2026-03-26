From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxKernel.kernels.linux_zen: fix update script, 6.18.13-zen1 -> 6.19.9-zen1
Date: Thu, 26 Mar 2026 09:28:39 +0000
Message-ID: <503367.c4133034344@nixpkgs.nixlore.dev>
In-Reply-To: <503367@nixpkgs.nixlore.dev>
References: <503367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503367#issuecomment-4133034344
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-503367-to-release-25.11 origin/release-25.11
cd .worktree/backport-503367-to-release-25.11
git switch --create backport-503367-to-release-25.11
git cherry-pick -x 6416e75475d26cf550f71a3370c22b0f0d53ddd3 4ceb3f35581a8ed908a21284105617d32ac59505
```
