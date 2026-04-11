From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cockpit: disable LoginTo by default
Date: Sat, 11 Apr 2026 10:26:15 +0000
Message-ID: <508083.c4229266369@nixpkgs.nixlore.dev>
In-Reply-To: <508083@nixpkgs.nixlore.dev>
References: <508083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508083#issuecomment-4229266369
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-508083-to-release-25.11 origin/release-25.11
cd .worktree/backport-508083-to-release-25.11
git switch --create backport-508083-to-release-25.11
git cherry-pick -x 560d08f1001f8d844be34de5fe66072b29c25f53
```
