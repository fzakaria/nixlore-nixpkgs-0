From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Ideamaker: 5.2.2.8570 -> 5.5.0.8810
Date: Fri, 16 Oct 2026 15:50:15 +0000
Message-ID: <568057.c6219240063@nixpkgs.nixlore.dev>
In-Reply-To: <568057@nixpkgs.nixlore.dev>
References: <568057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568057#issuecomment-6219240063
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-568057-to-release-26.05 origin/release-26.05
cd .worktree/backport-568057-to-release-26.05
git switch --create backport-568057-to-release-26.05
git cherry-pick -x 30a189095ae2ca453bfbbdb37a9f0c456859a3ba 87d5ec1880a5620ef8513f636e04683898c1636a f37d598b5bc679978ef75b904af62d3c9692fe8b 8a84375fa9f51c0f36721bf96d9c221a6a2daca5
```
