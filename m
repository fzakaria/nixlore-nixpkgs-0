From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/treefmt: add biome
Date: Wed, 20 Aug 2025 14:29:23 +0000
Message-ID: <435259.c3206664667@nixpkgs.nixlore.dev>
In-Reply-To: <435259@nixpkgs.nixlore.dev>
References: <435259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435259#issuecomment-3206664667
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-435259-to-release-25.05 origin/release-25.05
cd .worktree/backport-435259-to-release-25.05
git switch --create backport-435259-to-release-25.05
git cherry-pick -x 1fa55d3900e45cec4446c9da76f0f5d5c3ddf8c7 23b82b322868e32e3b0fcd60c08e03bf0a0ac505 9d5164bdb89b23103e8fb94d6f0bef75ac85f747 08c315672d2c902bf50c53efc823c6257b852162 46df6abf87f0893fb8580750c6c17f9e2dd8f498 3c0eec623643bc543197a3a6997c096aaebfc396 f668934bfdfa2a8069c7dc250c7d00daff44eef1
```
