From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nrfutil: 7.13.0 -> 8.1.1, package all installables
Date: Sat, 18 Oct 2025 07:55:14 +0000
Message-ID: <440671.c3417959996@nixpkgs.nixlore.dev>
In-Reply-To: <440671@nixpkgs.nixlore.dev>
References: <440671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440671#issuecomment-3417959996
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-440671-to-release-25.05 origin/release-25.05
cd .worktree/backport-440671-to-release-25.05
git switch --create backport-440671-to-release-25.05
git cherry-pick -x ee52b9f0875f9b0ea4bc914623593bff19305123 08ce46d8c26958c22d447ed33a9867f307844a4b f9dd23d457c1854ea96a0b5b6ffb81ef47629779 631d512b6fde779359bf67f7402f49cb7625a192
```
