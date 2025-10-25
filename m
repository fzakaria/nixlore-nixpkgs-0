From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: 38.0.1 -> 38.0.3
Date: Sat, 25 Oct 2025 20:24:53 +0000
Message-ID: <455400.c3447747392@nixpkgs.nixlore.dev>
In-Reply-To: <455400@nixpkgs.nixlore.dev>
References: <455400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455400#issuecomment-3447747392
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-455400-to-release-25.05 origin/release-25.05
cd .worktree/backport-455400-to-release-25.05
git switch --create backport-455400-to-release-25.05
git cherry-pick -x 9dd1fc3b06b853d5d8e870674a52a3c372b51bd5
```
