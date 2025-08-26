From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-allauth: add headless-spec optional dependencies
Date: Tue, 26 Aug 2025 14:40:56 +0000
Message-ID: <437118.c3224462182@nixpkgs.nixlore.dev>
In-Reply-To: <437118@nixpkgs.nixlore.dev>
References: <437118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437118#issuecomment-3224462182
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-437118-to-release-25.05 origin/release-25.05
cd .worktree/backport-437118-to-release-25.05
git switch --create backport-437118-to-release-25.05
git cherry-pick -x f2f4173088a33a261578c4bda2d606ce637be122 f27ef634658e87e7a905b8800250334cd27b35d6
```
