From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zookeeper: 3.9.3 -> 3.9.4
Date: Fri, 14 Nov 2025 08:33:05 +0000
Message-ID: <448545.c3531582157@nixpkgs.nixlore.dev>
In-Reply-To: <448545@nixpkgs.nixlore.dev>
References: <448545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448545#issuecomment-3531582157
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-448545-to-release-25.05 origin/release-25.05
cd .worktree/backport-448545-to-release-25.05
git switch --create backport-448545-to-release-25.05
git cherry-pick -x aa790dc6a2506165ca5c323cba0a7e8cfc39c274
```
