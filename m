From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fontconfig: 2.18.3 -> 2.18.4
Date: Mon, 23 Nov 2026 03:25:52 +0000
Message-ID: <591676.c7090736957@nixpkgs.nixlore.dev>
In-Reply-To: <591676@nixpkgs.nixlore.dev>
References: <591676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591676#issuecomment-7090736957
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-591676-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-591676-to-staging-26.05
git switch --create backport-591676-to-staging-26.05
git cherry-pick -x 535c6548dda476d185709824aa4dbb0282d44813 77c49d0b1a23a376d2df820d7bb6162f55166552
```
