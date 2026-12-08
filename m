From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] w3m: fix license
Date: Tue, 08 Dec 2026 16:08:24 +0000
Message-ID: <599385.c7522937309@nixpkgs.nixlore.dev>
In-Reply-To: <599385@nixpkgs.nixlore.dev>
References: <599385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599385#issuecomment-7522937309
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-599385-to-release-26.05 origin/release-26.05
cd .worktree/backport-599385-to-release-26.05
git switch --create backport-599385-to-release-26.05
git cherry-pick -x 41f191336a3dce710fc4b53ce035e0f6ca0541fd 8a9849af062a37f9faaa0322252d2b0c9ccfffb5
```
