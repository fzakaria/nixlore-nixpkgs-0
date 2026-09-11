From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: avoid rewriting boot order on update
Date: Fri, 11 Sep 2026 05:51:08 +0000
Message-ID: <545167.c5630110186@nixpkgs.nixlore.dev>
In-Reply-To: <545167@nixpkgs.nixlore.dev>
References: <545167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545167#issuecomment-5630110186
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-545167-to-release-26.05 origin/release-26.05
cd .worktree/backport-545167-to-release-26.05
git switch --create backport-545167-to-release-26.05
git cherry-pick -x 4dd37d80c3de1be68418ac940ffe2774dd517081
```
