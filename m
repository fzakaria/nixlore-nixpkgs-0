From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.nix_2_34: 2.34.7 -> 2.34.8
Date: Mon, 06 Jul 2026 23:32:54 +0000
Message-ID: <539074.c4898568986@nixpkgs.nixlore.dev>
In-Reply-To: <539074@nixpkgs.nixlore.dev>
References: <539074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539074#issuecomment-4898568986
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-nixos-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-nixos-26.05
git worktree add -d .worktree/backport-539074-to-staging-nixos-26.05 origin/staging-nixos-26.05
cd .worktree/backport-539074-to-staging-nixos-26.05
git switch --create backport-539074-to-staging-nixos-26.05
git cherry-pick -x 88b362d9770356c0170dcc01db2e6d56612be0b7 21fa30f174b4536539340dd72a3630964db12c98
```
