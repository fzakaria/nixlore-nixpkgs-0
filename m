From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] museum: 1.2.28 -> 1.3.10
Date: Tue, 10 Feb 2026 18:17:04 +0000
Message-ID: <487633.c3879912232@nixpkgs.nixlore.dev>
In-Reply-To: <487633@nixpkgs.nixlore.dev>
References: <487633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487633#issuecomment-3879912232
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-487633-to-release-25.11 origin/release-25.11
cd .worktree/backport-487633-to-release-25.11
git switch --create backport-487633-to-release-25.11
git cherry-pick -x dff2dfcea5e6955fa3a3a15da514ea05bbee4415
```
