From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishPlugins.pure: 4.15.0 -> 4.18.0
Date: Sat, 15 Aug 2026 23:53:58 +0000
Message-ID: <490223.c5304813736@nixpkgs.nixlore.dev>
In-Reply-To: <490223@nixpkgs.nixlore.dev>
References: <490223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490223#issuecomment-5304813736
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-490223-to-release-26.05 origin/release-26.05
cd .worktree/backport-490223-to-release-26.05
git switch --create backport-490223-to-release-26.05
git cherry-pick -x 2b8b7fa8129069b8d47515c0551e3a987a3d13e9
```
