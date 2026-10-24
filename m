From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMozillaMach: prune patches
Date: Sat, 24 Oct 2026 12:25:33 +0000
Message-ID: <578301.c6384184724@nixpkgs.nixlore.dev>
In-Reply-To: <578301@nixpkgs.nixlore.dev>
References: <578301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578301#issuecomment-6384184724
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-578301-to-release-26.05 origin/release-26.05
cd .worktree/backport-578301-to-release-26.05
git switch --create backport-578301-to-release-26.05
git cherry-pick -x ec417bf1e64194123767c071d063ef142879b6aa
```
