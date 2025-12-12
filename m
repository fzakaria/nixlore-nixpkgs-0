From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tests.overriding: buildPythonPackage: test `stdenv` customisation via `buildPythonPackage.override`
Date: Fri, 12 Dec 2025 08:24:51 +0000
Message-ID: <455462.c3645446369@nixpkgs.nixlore.dev>
In-Reply-To: <455462@nixpkgs.nixlore.dev>
References: <455462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455462#issuecomment-3645446369
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-455462-to-release-25.11 origin/release-25.11
cd .worktree/backport-455462-to-release-25.11
git switch --create backport-455462-to-release-25.11
git cherry-pick -x db3a787f4dadf653005a9dfdd639fb0e0b6c05b3 dacf4930a9000d4b00853125104db1006184edd1 06711e45a0316e0f33b4f903067b26e706773daf
```
