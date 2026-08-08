From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gforth: 0.7.9_20260715 -> 0.7.9_20260729
Date: Sat, 08 Aug 2026 16:17:35 +0000
Message-ID: <546663.c5226959833@nixpkgs.nixlore.dev>
In-Reply-To: <546663@nixpkgs.nixlore.dev>
References: <546663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546663#issuecomment-5226959833
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-546663-to-release-26.05 origin/release-26.05
cd .worktree/backport-546663-to-release-26.05
git switch --create backport-546663-to-release-26.05
git cherry-pick -x 239196586c77183fb72658ebc7989953131b51b4
```
