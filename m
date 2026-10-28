From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: october 2026 releases
Date: Wed, 28 Oct 2026 15:29:47 +0000
Message-ID: <579239.c6473200269@nixpkgs.nixlore.dev>
In-Reply-To: <579239@nixpkgs.nixlore.dev>
References: <579239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579239#issuecomment-6473200269
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-579239-to-release-26.05 origin/release-26.05
cd .worktree/backport-579239-to-release-26.05
git switch --create backport-579239-to-release-26.05
git cherry-pick -x d74e53bf88c5b3a33f3c1729fa7d12410c9bbba7 0ceaf1dadc3b750a70da0ab714cbb657f66e1c5b 6ae1de4500eaf4cc0e662debaac1845654e8948a 5e9f2fed541f73046e38d988cf2657885a67995a 4e56bf3b11af537affd20d3dc0562e236df75b39 35be3fdb674712592befdd51637effd261a63b1f cad176e5180726bc2631df8ab36e228276632806 d1382e429e97772a14fbf023b0790d4a4276ca74
```
