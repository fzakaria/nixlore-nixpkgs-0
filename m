From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm_10: 10.33.2 -> 10.33.4
Date: Sat, 09 May 2026 09:21:42 +0000
Message-ID: <517696.c4412146059@nixpkgs.nixlore.dev>
In-Reply-To: <517696@nixpkgs.nixlore.dev>
References: <517696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517696#issuecomment-4412146059
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-517696-to-release-25.11 origin/release-25.11
cd .worktree/backport-517696-to-release-25.11
git switch --create backport-517696-to-release-25.11
git cherry-pick -x 880a0623fa1fbc19ff7a9964b4b4d3d953435569
```
