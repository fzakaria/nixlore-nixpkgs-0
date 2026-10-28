From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: remove runtime packages from deps.json
Date: Wed, 28 Oct 2026 15:03:30 +0000
Message-ID: <579658.c6472557368@nixpkgs.nixlore.dev>
In-Reply-To: <579658@nixpkgs.nixlore.dev>
References: <579658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579658#issuecomment-6472557368
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-579658-to-release-26.05 origin/release-26.05
cd .worktree/backport-579658-to-release-26.05
git switch --create backport-579658-to-release-26.05
git cherry-pick -x 673e0983c86a21c7658fbf2323ae3597dcc28f18 b15c34ba6b452dd4d42767e804eedeec449b596b b2443c26d9bd5787532fafc897741e02e66a0fc4 391e503101b1ead66b5645f634461f2ed20e8a80
```
