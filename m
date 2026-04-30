From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cyberchef: 10.23.0 -> 11.0.0
Date: Thu, 30 Apr 2026 20:49:19 +0000
Message-ID: <515008.c4356057748@nixpkgs.nixlore.dev>
In-Reply-To: <515008@nixpkgs.nixlore.dev>
References: <515008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515008#issuecomment-4356057748
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-515008-to-release-25.11 origin/release-25.11
cd .worktree/backport-515008-to-release-25.11
git switch --create backport-515008-to-release-25.11
git cherry-pick -x 064019526f5cb2622a1bb9fb4f88a023e8f93729
```
