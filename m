From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qui: 1.8.0 -> 1.8.1
Date: Mon, 08 Dec 2025 16:38:25 +0000
Message-ID: <466901.c3627920994@nixpkgs.nixlore.dev>
In-Reply-To: <466901@nixpkgs.nixlore.dev>
References: <466901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466901#issuecomment-3627920994
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-466901-to-release-25.11 origin/release-25.11
cd .worktree/backport-466901-to-release-25.11
git switch --create backport-466901-to-release-25.11
git cherry-pick -x 16e9d524234eed7fb3a32ea0a18d6a7cc8eb88cc
```
