From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Tue, 28 Oct 2025 07:15:26 +0000
Message-ID: <450864.c3454945920@nixpkgs.nixlore.dev>
In-Reply-To: <450864@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#issuecomment-3454945920
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-450864-to-release-25.05 origin/release-25.05
cd .worktree/backport-450864-to-release-25.05
git switch --create backport-450864-to-release-25.05
git cherry-pick -x 264ca123977512396408e9ccd69fc5326e7dac5b e4a1af0847d36a9b8a3c3ead3950c634003d8074 f3f9a335b5496ff8268258ea92e2093f1d5e5807 7ff3f688eef44651c0dc3cd9a30e73b79699a641 ff336e2ecdbc377b6fcaad25171d7d5fd6209839 c0c66842579a9606d5e2eced724bad794d7c2f1d 22406446cd35069f6d1fa3de854dc1fc90c936ee 6d89dcd57701a839654f78afc62466b94e55a3b2 428bd8f1a256bf7864a63134b96005517c1aa371 ddf8b5da4a6d7fc8b30387e5a5626b0309967cca 7636389851e31bf2f5d7712c009105e33a66a750
```
