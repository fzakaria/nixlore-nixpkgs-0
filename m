From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.kernels.linux_zen: 6.19.11 -> 6.19.12
Date: Sun, 19 Apr 2026 11:32:18 +0000
Message-ID: <511349.c4275805077@nixpkgs.nixlore.dev>
In-Reply-To: <511349@nixpkgs.nixlore.dev>
References: <511349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511349#issuecomment-4275805077
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-511349-to-release-25.11 origin/release-25.11
cd .worktree/backport-511349-to-release-25.11
git switch --create backport-511349-to-release-25.11
git cherry-pick -x f32b0250a690c5aceb0fbe033c896a1a1bc7ca70
```
