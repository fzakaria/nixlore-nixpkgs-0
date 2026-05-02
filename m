From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teleport: Use pnpm fetcherVersion 3; teleport_17: 17.7.20 -> 17.7.23; teleport_18: 18.7.2 -> 18.7.6
Date: Sat, 02 May 2026 04:53:08 +0000
Message-ID: <515644.c4362989163@nixpkgs.nixlore.dev>
In-Reply-To: <515644@nixpkgs.nixlore.dev>
References: <515644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515644#issuecomment-4362989163
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-515644-to-release-25.11 origin/release-25.11
cd .worktree/backport-515644-to-release-25.11
git switch --create backport-515644-to-release-25.11
git cherry-pick -x b889b174b284dee80766eca84e8da2f9d0766ab0
```
