From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexttrace: 1.7.0 -> 1.7.1
Date: Tue, 28 Jul 2026 12:45:00 +0000
Message-ID: <541157.c5104305251@nixpkgs.nixlore.dev>
In-Reply-To: <541157@nixpkgs.nixlore.dev>
References: <541157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541157#issuecomment-5104305251
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-541157-to-release-26.05 origin/release-26.05
cd .worktree/backport-541157-to-release-26.05
git switch --create backport-541157-to-release-26.05
git cherry-pick -x c3cdc7f12625f43b50d9eded00987b174d9a98fa
```
