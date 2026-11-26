From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-binstall: 1.27.0 -> 1.28.0
Date: Thu, 26 Nov 2026 02:55:55 +0000
Message-ID: <593346.c7181245226@nixpkgs.nixlore.dev>
In-Reply-To: <593346@nixpkgs.nixlore.dev>
References: <593346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593346#issuecomment-7181245226
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-593346-to-release-26.05 origin/release-26.05
cd .worktree/backport-593346-to-release-26.05
git switch --create backport-593346-to-release-26.05
git cherry-pick -x 6fcf50ebce8e455b3aa9660322f50dc072ca464b
```
