From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bookstack: 25.07 -> 25.07.1
Date: Wed, 20 Aug 2025 07:18:57 +0000
Message-ID: <434912.c3204530177@nixpkgs.nixlore.dev>
In-Reply-To: <434912@nixpkgs.nixlore.dev>
References: <434912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434912#issuecomment-3204530177
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-434912-to-release-25.05 origin/release-25.05
cd .worktree/backport-434912-to-release-25.05
git switch --create backport-434912-to-release-25.05
git cherry-pick -x 76c006aa46297a9eea3767d2929625edde008d26
```
