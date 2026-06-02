From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubelogin-oidc: 1.36.1 -> 1.36.2
Date: Tue, 02 Jun 2026 17:00:37 +0000
Message-ID: <526994.c4604808328@nixpkgs.nixlore.dev>
In-Reply-To: <526994@nixpkgs.nixlore.dev>
References: <526994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526994#issuecomment-4604808328
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-526994-to-release-25.11 origin/release-25.11
cd .worktree/backport-526994-to-release-25.11
git switch --create backport-526994-to-release-25.11
git cherry-pick -x 6bb9c87befbf7300817b1e3266582f9f51710874
```
