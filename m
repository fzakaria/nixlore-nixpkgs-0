From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bind: 9.20.24 -> 9.20.26, fix tests, enable structuredAttrs, adopt
Date: Mon, 27 Jul 2026 10:29:51 +0000
Message-ID: <536032.c5090221662@nixpkgs.nixlore.dev>
In-Reply-To: <536032@nixpkgs.nixlore.dev>
References: <536032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536032#issuecomment-5090221662
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-nixos-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-nixos-26.05
git worktree add -d .worktree/backport-536032-to-staging-nixos-26.05 origin/staging-nixos-26.05
cd .worktree/backport-536032-to-staging-nixos-26.05
git switch --create backport-536032-to-staging-nixos-26.05
git cherry-pick -x a5f4424afe571e1644b9d299cf46bbd7a1288a21 3af077a023c39694c0c72d75f3c4e1922873c149 dc51fd7311aa5c07ebb050111a3e659d9ccc7287 d4b42fbc4106dd472f6f028b4aa38c1b0f28350b
```
