From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx-sso: 0.27.6 -> 0.27.7
Date: Wed, 08 Apr 2026 14:31:06 +0000
Message-ID: <507953.c4207026133@nixpkgs.nixlore.dev>
In-Reply-To: <507953@nixpkgs.nixlore.dev>
References: <507953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507953#issuecomment-4207026133
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-507953-to-release-25.11 origin/release-25.11
cd .worktree/backport-507953-to-release-25.11
git switch --create backport-507953-to-release-25.11
git cherry-pick -x 78b37a61b5cb6dcb8b799d6f8ef6b9cdb062ee3d
```
