From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty-img: 1.1.0 -> 1.1.1
Date: Sat, 08 Aug 2026 19:04:34 +0000
Message-ID: <514505.c5227647642@nixpkgs.nixlore.dev>
In-Reply-To: <514505@nixpkgs.nixlore.dev>
References: <514505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514505#issuecomment-5227647642
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-514505-to-release-26.05 origin/release-26.05
cd .worktree/backport-514505-to-release-26.05
git switch --create backport-514505-to-release-26.05
git cherry-pick -x b05e9b0ab1d2f439a6e0275496c2afa8815f26c2
```
