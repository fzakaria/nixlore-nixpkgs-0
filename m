From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubelogin-oidc: 1.35.0 -> 1.35.2
Date: Mon, 12 Jan 2026 14:32:53 +0000
Message-ID: <479034.c3738847359@nixpkgs.nixlore.dev>
In-Reply-To: <479034@nixpkgs.nixlore.dev>
References: <479034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479034#issuecomment-3738847359
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-479034-to-release-25.11 origin/release-25.11
cd .worktree/backport-479034-to-release-25.11
git switch --create backport-479034-to-release-25.11
git cherry-pick -x 7415d97a7abd34d79fc5f699eb1fb1e576dfc0e2
```
