From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak-config-cli: move to top-level package
Date: Mon, 30 Mar 2026 22:55:37 +0000
Message-ID: <504480.c4158658294@nixpkgs.nixlore.dev>
In-Reply-To: <504480@nixpkgs.nixlore.dev>
References: <504480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504480#issuecomment-4158658294
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-504480-to-release-25.11 origin/release-25.11
cd .worktree/backport-504480-to-release-25.11
git switch --create backport-504480-to-release-25.11
git cherry-pick -x bcb5c2b5f80b0bd65bfe05aedaaf3c4d86a4f116
```
