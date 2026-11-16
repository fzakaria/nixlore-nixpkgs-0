From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] k3s: update all packages
Date: Mon, 16 Nov 2026 10:46:53 +0000
Message-ID: <573358.c6914260127@nixpkgs.nixlore.dev>
In-Reply-To: <573358@nixpkgs.nixlore.dev>
References: <573358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573358#issuecomment-6914260127
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-573358-to-release-26.05 origin/release-26.05
cd .worktree/backport-573358-to-release-26.05
git switch --create backport-573358-to-release-26.05
git cherry-pick -x 1975f10693a3e9b52c356151426410f3b80a7fbb 5128c9257740728b5df325a9ecb593cb897da3a9 bd2d874a7a60358b4c5773cd5f9e5730427469ae 8a17d94c5de3475a129d05849dccbd163e0b3e47
```
