From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Nextcloud updates (32.0.8, 33.0.2)
Date: Mon, 06 Apr 2026 15:45:10 +0000
Message-ID: <507205.c4193265897@nixpkgs.nixlore.dev>
In-Reply-To: <507205@nixpkgs.nixlore.dev>
References: <507205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507205#issuecomment-4193265897
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-507205-to-release-25.11 origin/release-25.11
cd .worktree/backport-507205-to-release-25.11
git switch --create backport-507205-to-release-25.11
git cherry-pick -x 93d304140df84bf7572df3274b7b9070f826977e e151b895d3d4e01bb46320236b79978aebedc11c 0571ea8aca45871d3f6c524bf3c077fe2e546c96
```
