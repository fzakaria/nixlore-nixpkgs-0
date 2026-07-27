From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zrok: 2.0.1 -> 2.0.4
Date: Mon, 27 Jul 2026 08:20:10 +0000
Message-ID: <546171.c5088971958@nixpkgs.nixlore.dev>
In-Reply-To: <546171@nixpkgs.nixlore.dev>
References: <546171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546171#issuecomment-5088971958
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-546171-to-release-26.05 origin/release-26.05
cd .worktree/backport-546171-to-release-26.05
git switch --create backport-546171-to-release-26.05
git cherry-pick -x 14e5e381ead909790467a3b7dc39f1ee0b7ea1c8
```
