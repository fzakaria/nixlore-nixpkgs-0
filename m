From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.kernels.linux_lqx: 6.18.13 -> 6.19.6
Date: Sat, 07 Mar 2026 13:40:17 +0000
Message-ID: <497509.c4016543183@nixpkgs.nixlore.dev>
In-Reply-To: <497509@nixpkgs.nixlore.dev>
References: <497509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497509#issuecomment-4016543183
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-497509-to-release-25.11 origin/release-25.11
cd .worktree/backport-497509-to-release-25.11
git switch --create backport-497509-to-release-25.11
git cherry-pick -x e2737ee03aac0b70ac5c9e24e89132d6946571de
```
