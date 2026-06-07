From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libslirp: 4.9.1 -> 4.9.3
Date: Sun, 07 Jun 2026 23:08:18 +0000
Message-ID: <523645.c4644376750@nixpkgs.nixlore.dev>
In-Reply-To: <523645@nixpkgs.nixlore.dev>
References: <523645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523645#issuecomment-4644376750
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-523645-to-release-25.11 origin/release-25.11
cd .worktree/backport-523645-to-release-25.11
git switch --create backport-523645-to-release-25.11
git cherry-pick -x 4f55b18b6e618ee6f2f97cb2a828caf81d3d1cd2 238e6ff7d80576087d74e817eb1793c13164acdc
```
