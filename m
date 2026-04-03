From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: 4.6.1-stable -> 4.6.2-stable
Date: Fri, 03 Apr 2026 11:09:56 +0000
Message-ID: <506062.c4183034404@nixpkgs.nixlore.dev>
In-Reply-To: <506062@nixpkgs.nixlore.dev>
References: <506062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506062#issuecomment-4183034404
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-506062-to-release-25.11 origin/release-25.11
cd .worktree/backport-506062-to-release-25.11
git switch --create backport-506062-to-release-25.11
git cherry-pick -x dbb6716c93732364ae58bd26f5cdd4c4d73eadd9
```
