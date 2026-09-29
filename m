From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: 0.64.1 -> 0.64.2
Date: Tue, 29 Sep 2026 20:26:37 +0000
Message-ID: <566864.c5898158876@nixpkgs.nixlore.dev>
In-Reply-To: <566864@nixpkgs.nixlore.dev>
References: <566864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566864#issuecomment-5898158876
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-566864-to-release-26.05 origin/release-26.05
cd .worktree/backport-566864-to-release-26.05
git switch --create backport-566864-to-release-26.05
git cherry-pick -x d651009a6cab5b336af1f95b845c92524f85cda9
```
