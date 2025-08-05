From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paretosecurity: 0.2.39 -> 0.3.2
Date: Tue, 05 Aug 2025 20:18:21 +0000
Message-ID: <430991.c3156510779@nixpkgs.nixlore.dev>
In-Reply-To: <430991@nixpkgs.nixlore.dev>
References: <430991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430991#issuecomment-3156510779
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-430991-to-release-25.05 origin/release-25.05
cd .worktree/backport-430991-to-release-25.05
git switch --create backport-430991-to-release-25.05
git cherry-pick -x a667834a5fe2e18dd4405ddc19679dae7566c4b1
```
