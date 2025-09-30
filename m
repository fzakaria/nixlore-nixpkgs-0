From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.16.4 -> 0.17.2
Date: Tue, 30 Sep 2025 14:47:36 +0000
Message-ID: <444233.c3352568716@nixpkgs.nixlore.dev>
In-Reply-To: <444233@nixpkgs.nixlore.dev>
References: <444233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444233#issuecomment-3352568716
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-444233-to-release-25.05 origin/release-25.05
cd .worktree/backport-444233-to-release-25.05
git switch --create backport-444233-to-release-25.05
git cherry-pick -x b15c68e400a81b9090a020121aa8a8d263d1db81
```
