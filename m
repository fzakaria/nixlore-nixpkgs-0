From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogup: 1.9.1 -> 1.9.3
Date: Thu, 17 Sep 2026 03:46:07 +0000
Message-ID: <564082.c5708152362@nixpkgs.nixlore.dev>
In-Reply-To: <564082@nixpkgs.nixlore.dev>
References: <564082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564082#issuecomment-5708152362
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-564082-to-release-26.05 origin/release-26.05
cd .worktree/backport-564082-to-release-26.05
git switch --create backport-564082-to-release-26.05
git cherry-pick -x f4fdda5cb8313e223dbe0f3852df9533242a7379
```
