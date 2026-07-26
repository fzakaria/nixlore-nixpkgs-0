From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine: 12.5.1 -> 12.5.2
Date: Sun, 26 Jul 2026 17:27:30 +0000
Message-ID: <545958.c5084590692@nixpkgs.nixlore.dev>
In-Reply-To: <545958@nixpkgs.nixlore.dev>
References: <545958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545958#issuecomment-5084590692
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-545958-to-release-26.05 origin/release-26.05
cd .worktree/backport-545958-to-release-26.05
git switch --create backport-545958-to-release-26.05
git cherry-pick -x 0dcfd77351fa88819e1be679171360c657f1530d
```
