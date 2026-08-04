From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.icalendar: 7.2.0 -> 7.2.2
Date: Tue, 04 Aug 2026 13:39:32 +0000
Message-ID: <545121.c5179860494@nixpkgs.nixlore.dev>
In-Reply-To: <545121@nixpkgs.nixlore.dev>
References: <545121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545121#issuecomment-5179860494
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-545121-to-release-26.05 origin/release-26.05
cd .worktree/backport-545121-to-release-26.05
git switch --create backport-545121-to-release-26.05
git cherry-pick -x d71711a1cb5e26edb73a6979f21df837c6e08776 b37067cb6cd2b1e38e2d5d16ee10be6107245a35 b12f1df1146afdfdb6f86688c07231f025d51053
```
