From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.kernels.linux_lqx: 6.16.11 -> 6.17.4
Date: Mon, 20 Oct 2025 09:02:22 +0000
Message-ID: <453709.c3421142402@nixpkgs.nixlore.dev>
In-Reply-To: <453709@nixpkgs.nixlore.dev>
References: <453709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453709#issuecomment-3421142402
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-453709-to-release-25.05 origin/release-25.05
cd .worktree/backport-453709-to-release-25.05
git switch --create backport-453709-to-release-25.05
git cherry-pick -x e0e14625eaf663a42f1b8a3c953b6d0fec16a2f8
```
