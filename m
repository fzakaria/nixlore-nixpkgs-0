From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tmux: 3.7 -> 3.7b
Date: Sat, 04 Jul 2026 14:56:57 +0000
Message-ID: <537538.c4882565877@nixpkgs.nixlore.dev>
In-Reply-To: <537538@nixpkgs.nixlore.dev>
References: <537538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537538#issuecomment-4882565877
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-537538-to-release-26.05 origin/release-26.05
cd .worktree/backport-537538-to-release-26.05
git switch --create backport-537538-to-release-26.05
git cherry-pick -x 40b0a76c94309deaee333e84d0aa00e22776ab0c 1ec413ad635782eb17d5475f8092618fb11dc62c 4055b857d7a3c7fa62f624fe3cbc89182ca6c005
```
