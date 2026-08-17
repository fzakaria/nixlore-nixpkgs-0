From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonlight: 2026.7.0 -> 2026.8.0
Date: Mon, 17 Aug 2026 20:19:27 +0000
Message-ID: <553253.c5319785715@nixpkgs.nixlore.dev>
In-Reply-To: <553253@nixpkgs.nixlore.dev>
References: <553253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553253#issuecomment-5319785715
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-553253-to-release-26.05 origin/release-26.05
cd .worktree/backport-553253-to-release-26.05
git switch --create backport-553253-to-release-26.05
git cherry-pick -x 4843135c5685f77843e2b2e8c07971aedd8f70b5
```
