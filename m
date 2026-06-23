From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beamPackages.elixir_1_20: 1.20.1 -> 1.20.2
Date: Tue, 23 Jun 2026 22:13:58 +0000
Message-ID: <534640.c4783944081@nixpkgs.nixlore.dev>
In-Reply-To: <534640@nixpkgs.nixlore.dev>
References: <534640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534640#issuecomment-4783944081
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-534640-to-release-26.05 origin/release-26.05
cd .worktree/backport-534640-to-release-26.05
git switch --create backport-534640-to-release-26.05
git cherry-pick -x 6d9595d031b2bd09c67c5edae5bf576cd19d0fec
```
