From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ed-odyssey-materials-helper: 3.0.6 -> 3.0.7
Date: Fri, 10 Oct 2025 17:05:26 +0000
Message-ID: <449959.c3391254852@nixpkgs.nixlore.dev>
In-Reply-To: <449959@nixpkgs.nixlore.dev>
References: <449959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449959#issuecomment-3391254852
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-449959-to-release-25.05 origin/release-25.05
cd .worktree/backport-449959-to-release-25.05
git switch --create backport-449959-to-release-25.05
git cherry-pick -x a0c055e7db3b69102815308a3292e4f581c24061
```
