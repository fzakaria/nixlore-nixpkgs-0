From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.24.2586 -> 0.24.2663
Date: Fri, 25 Sep 2026 09:05:44 +0000
Message-ID: <566714.c5829810177@nixpkgs.nixlore.dev>
In-Reply-To: <566714@nixpkgs.nixlore.dev>
References: <566714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566714#issuecomment-5829810177
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-566714-to-release-26.05 origin/release-26.05
cd .worktree/backport-566714-to-release-26.05
git switch --create backport-566714-to-release-26.05
git cherry-pick -x e00c760f976fc311554493366239f779d8ff7b7f
```
