From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] heroic{,-unwrapped}: 2.18.1 -> 2.19.1, adopt
Date: Thu, 29 Jan 2026 16:00:03 +0000
Message-ID: <484137.c3818603139@nixpkgs.nixlore.dev>
In-Reply-To: <484137@nixpkgs.nixlore.dev>
References: <484137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484137#issuecomment-3818603139
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-484137-to-release-25.11 origin/release-25.11
cd .worktree/backport-484137-to-release-25.11
git switch --create backport-484137-to-release-25.11
git cherry-pick -x 55c588f8509fcb96639abdd6ebd7a78dcfd7628b beb8df367fa0b9bd46369e2c792ba22ac8c52c2d e3927347ba71928416ba3550187939e553b601a5 2ef4171edeeb1c0308b3e44811ed91c04f860879 8bd429fe3f42c43caab04aa924c2af76936d2604
```
