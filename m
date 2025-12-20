From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/{k3s,rke2}: merge & cleanup
Date: Sat, 20 Dec 2025 14:21:39 +0000
Message-ID: <469788.c3677857067@nixpkgs.nixlore.dev>
In-Reply-To: <469788@nixpkgs.nixlore.dev>
References: <469788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469788#issuecomment-3677857067
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-469788-to-release-25.11 origin/release-25.11
cd .worktree/backport-469788-to-release-25.11
git switch --create backport-469788-to-release-25.11
git cherry-pick -x 2f5bd8e63ab497c7c2fb6e0e511c67a8dc4f073d e963fce108f2981e300f5dca663a15b4b1b6f96a 49bd3e5ef62ca60cfaf19fd577c33c1adb6d3e6b
```
