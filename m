From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio-experimental: 2.0.60 -> 2.0.64
Date: Mon, 18 Aug 2025 22:25:26 +0000
Message-ID: <434284.c3198602913@nixpkgs.nixlore.dev>
In-Reply-To: <434284@nixpkgs.nixlore.dev>
References: <434284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434284#issuecomment-3198602913
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-434284-to-release-25.05 origin/release-25.05
cd .worktree/backport-434284-to-release-25.05
git switch --create backport-434284-to-release-25.05
git cherry-pick -x a95c3ed5933b60f6c187d65a1c7108903574ebb7
```
