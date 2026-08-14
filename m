From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nss_latest: 3.126 -> 3.127
Date: Fri, 14 Aug 2026 13:46:50 +0000
Message-ID: <552406.c5294033291@nixpkgs.nixlore.dev>
In-Reply-To: <552406@nixpkgs.nixlore.dev>
References: <552406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552406#issuecomment-5294033291
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-552406-to-release-26.05 origin/release-26.05
cd .worktree/backport-552406-to-release-26.05
git switch --create backport-552406-to-release-26.05
git cherry-pick -x 6cb968ffd1a7d65f337ed3a7b5156fdf24fc9c80 42b65a6bc83b9d6c298a4ff91703ef6651ba8027
```
