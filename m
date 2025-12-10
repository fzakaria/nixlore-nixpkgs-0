From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.monai: 1.5.0 -> 1.5.1
Date: Wed, 10 Dec 2025 17:44:13 +0000
Message-ID: <445297.c3638256431@nixpkgs.nixlore.dev>
In-Reply-To: <445297@nixpkgs.nixlore.dev>
References: <445297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445297#issuecomment-3638256431
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-445297-to-release-25.05 origin/release-25.05
cd .worktree/backport-445297-to-release-25.05
git switch --create backport-445297-to-release-25.05
git cherry-pick -x 55fc31bdd8fb58148593fe67e3db2a87f26ac6fd
```
