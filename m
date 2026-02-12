From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] frankenphp: update github owner; add versionCheckHook, adopt
Date: Thu, 12 Feb 2026 21:30:43 +0000
Message-ID: <486566.c3893486312@nixpkgs.nixlore.dev>
In-Reply-To: <486566@nixpkgs.nixlore.dev>
References: <486566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486566#issuecomment-3893486312
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-486566-to-release-25.11 origin/release-25.11
cd .worktree/backport-486566-to-release-25.11
git switch --create backport-486566-to-release-25.11
git cherry-pick -x 2da15b58ab4ad908b93bdc972f747cb07d5782f7 626b549aecea280145d3ed52a6508a1b06a9a183 aba0461602c8123d1ac2a3e74c9e525b26defc72 6c7cbd8a3c24c25b8f067e04d5d665b9cc06dedb
```
