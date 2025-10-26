From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.kernels.linux_lqx: 6.17.4 -> 6.17.5
Date: Sun, 26 Oct 2025 09:01:54 +0000
Message-ID: <455745.c3448232527@nixpkgs.nixlore.dev>
In-Reply-To: <455745@nixpkgs.nixlore.dev>
References: <455745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455745#issuecomment-3448232527
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-455745-to-release-25.05 origin/release-25.05
cd .worktree/backport-455745-to-release-25.05
git switch --create backport-455745-to-release-25.05
git cherry-pick -x 99e482376210fd1d22b7e5193186a778df29a9ef
```
