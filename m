From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] ci/treefmt: remove K3s test exclusion from yamlfmt
Date: Sat, 13 Dec 2025 16:22:39 +0000
Message-ID: <470279.c3649583900@nixpkgs.nixlore.dev>
In-Reply-To: <470279@nixpkgs.nixlore.dev>
References: <470279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470279#issuecomment-3649583900
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-470279-to-release-25.05 origin/release-25.05
cd .worktree/backport-470279-to-release-25.05
git switch --create backport-470279-to-release-25.05
git cherry-pick -x 0336c4171ff5e6a4d9ce826115a7bda0f79d21ba
```
