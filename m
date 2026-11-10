From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] publicsuffix-list: 0-unstable-2026-09-02 -> 0-unstable-2026-10-22
Date: Tue, 10 Nov 2026 08:06:52 +0000
Message-ID: <563141.c6762290401@nixpkgs.nixlore.dev>
In-Reply-To: <563141@nixpkgs.nixlore.dev>
References: <563141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563141#issuecomment-6762290401
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-563141-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-563141-to-staging-26.05
git switch --create backport-563141-to-staging-26.05
git cherry-pick -x ed424d8a01127e8aa2e6752c1d2e23ac00167be3
```
