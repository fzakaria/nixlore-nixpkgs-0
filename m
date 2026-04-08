From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: 1.16.3 -> 1.16.4
Date: Wed, 08 Apr 2026 03:53:41 +0000
Message-ID: <507753.c4203693800@nixpkgs.nixlore.dev>
In-Reply-To: <507753@nixpkgs.nixlore.dev>
References: <507753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507753#issuecomment-4203693800
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-507753-to-release-25.11 origin/release-25.11
cd .worktree/backport-507753-to-release-25.11
git switch --create backport-507753-to-release-25.11
git cherry-pick -x d8b310de38db43696a48c32d069aa15bbd2bf335
```
