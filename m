From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] repath-studio: add nixos test
Date: Fri, 27 Feb 2026 10:14:58 +0000
Message-ID: <494608.c3972010729@nixpkgs.nixlore.dev>
In-Reply-To: <494608@nixpkgs.nixlore.dev>
References: <494608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494608#issuecomment-3972010729
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-494608-to-release-25.11 origin/release-25.11
cd .worktree/backport-494608-to-release-25.11
git switch --create backport-494608-to-release-25.11
git cherry-pick -x 093d78df58f5cae2df05c07df17d3acfd3a48e05
```
