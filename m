From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siyuan: 3.5.10 -> 3.6.0
Date: Sun, 22 Mar 2026 02:47:22 +0000
Message-ID: <500300.c4105173205@nixpkgs.nixlore.dev>
In-Reply-To: <500300@nixpkgs.nixlore.dev>
References: <500300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500300#issuecomment-4105173205
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-500300-to-release-25.11 origin/release-25.11
cd .worktree/backport-500300-to-release-25.11
git switch --create backport-500300-to-release-25.11
git cherry-pick -x ee02688302e986ac507db6347298c524bf1250c5
```
