From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zabbix70: 7.0.17 -> 7.0.18
Date: Fri, 26 Sep 2025 17:51:19 +0000
Message-ID: <439449.c3339853339@nixpkgs.nixlore.dev>
In-Reply-To: <439449@nixpkgs.nixlore.dev>
References: <439449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439449#issuecomment-3339853339
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-439449-to-release-25.05 origin/release-25.05
cd .worktree/backport-439449-to-release-25.05
git switch --create backport-439449-to-release-25.05
git cherry-pick -x 3264f7c600795d64431b49c4eb86e1b93a464fad
```
