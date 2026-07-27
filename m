From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libssh2: patch CVE-2026-58050 and CVE-2026-58051
Date: Mon, 27 Jul 2026 09:22:15 +0000
Message-ID: <543937.c5089572077@nixpkgs.nixlore.dev>
In-Reply-To: <543937@nixpkgs.nixlore.dev>
References: <543937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543937#issuecomment-5089572077
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-543937-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-543937-to-staging-26.05
git switch --create backport-543937-to-staging-26.05
git cherry-pick -x 572bf8abb5d7a93705ecdf2834f0bd7d675c7e95 19c05bc5b549b436bd25fcd136d3af9d0bc964dc
```
