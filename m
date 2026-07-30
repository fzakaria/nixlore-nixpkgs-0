From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: fix fetchPnpmDeps fetcherVersion typo
Date: Thu, 30 Jul 2026 09:49:38 +0000
Message-ID: <544818.c5129270020@nixpkgs.nixlore.dev>
In-Reply-To: <544818@nixpkgs.nixlore.dev>
References: <544818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544818#issuecomment-5129270020
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-544818-to-release-26.05 origin/release-26.05
cd .worktree/backport-544818-to-release-26.05
git switch --create backport-544818-to-release-26.05
git cherry-pick -x cf49cb9883eacca258c8166a73c123a3ff9011ba
```
