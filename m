From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monero-cli: 0.18.5.1 -> 0.18.5.4 & monero-gui: 0.18.5.2 -> 0.18.5.4
Date: Tue, 03 Nov 2026 12:55:24 +0000
Message-ID: <580089.c6604342347@nixpkgs.nixlore.dev>
In-Reply-To: <580089@nixpkgs.nixlore.dev>
References: <580089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580089#issuecomment-6604342347
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-580089-to-release-26.05 origin/release-26.05
cd .worktree/backport-580089-to-release-26.05
git switch --create backport-580089-to-release-26.05
git cherry-pick -x 510ed3c3618f5a6567e5fca28baa48463e001808
```
