From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Factor out the NixOS `meta.maintainers` module
Date: Thu, 21 Aug 2025 08:11:53 +0000
Message-ID: <431450.c3209487346@nixpkgs.nixlore.dev>
In-Reply-To: <431450@nixpkgs.nixlore.dev>
References: <431450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431450#issuecomment-3209487346
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-431450-to-release-25.05 origin/release-25.05
cd .worktree/backport-431450-to-release-25.05
git switch --create backport-431450-to-release-25.05
git cherry-pick -x efaca0c196f8d9a40956a9df8b7927103514b876 dcc0ee9ea10ddfb31f1eb4827379ef0aa91e95d5 0c156a71440105a9fe1fbc1d89275ff3fe94c92a 79748defd7b70924445ca08fdd8daee42d40c89c 1cafa1fd7ec8253c9490c2fa1edf51d6a70d47b9 e9f9e2dab1274664683887df3f1c1405c64de58f
```
