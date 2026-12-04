From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sympa: 6.2.76 -> 6.2.80
Date: Fri, 04 Dec 2026 10:47:33 +0000
Message-ID: <596052.c7409199368@nixpkgs.nixlore.dev>
In-Reply-To: <596052@nixpkgs.nixlore.dev>
References: <596052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596052#issuecomment-7409199368
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-596052-to-release-26.11 origin/release-26.11
cd .worktree/backport-596052-to-release-26.11
git switch --create backport-596052-to-release-26.11
git cherry-pick -x 250317eef3cb55a7bfac58824ef5106ea3d1e322 c09340044282ec993c1f2ddc3b41b74c0ceefd02 96b41113337dad79e5fb4932ea737aad7eaf80ac c2b913c22a2f2556e63e82394685f50618a7eb36 1be2a659747ff32b346798a6c47893bfa560c0c0 353911851e5f2eb10129942bbf446bfe7b8e9546
```
