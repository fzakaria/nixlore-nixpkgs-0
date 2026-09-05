From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] songrec: 0.7.3 -> 0.7.4
Date: Sat, 05 Sep 2026 20:37:08 +0000
Message-ID: <533000.c5554622341@nixpkgs.nixlore.dev>
In-Reply-To: <533000@nixpkgs.nixlore.dev>
References: <533000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533000#issuecomment-5554622341
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-533000-to-release-26.05 origin/release-26.05
cd .worktree/backport-533000-to-release-26.05
git switch --create backport-533000-to-release-26.05
git cherry-pick -x 1378cd4282f5f4dd0de29568835e0b826adcd28f
```
