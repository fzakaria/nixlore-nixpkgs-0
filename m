From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ca-certs-nss: 3.131.1 -> 3.134
Date: Thu, 26 Nov 2026 10:20:59 +0000
Message-ID: <593253.c7189246546@nixpkgs.nixlore.dev>
In-Reply-To: <593253@nixpkgs.nixlore.dev>
References: <593253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593253#issuecomment-7189246546
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-593253-to-release-26.05 origin/release-26.05
cd .worktree/backport-593253-to-release-26.05
git switch --create backport-593253-to-release-26.05
git cherry-pick -x 123f108011d39f913e09c12ed7fec11fe4fe93fc
```
