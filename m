From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zapzap: update meta.homepage
Date: Fri, 19 Sep 2025 08:04:20 +0000
Message-ID: <444139.c3311089233@nixpkgs.nixlore.dev>
In-Reply-To: <444139@nixpkgs.nixlore.dev>
References: <444139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444139#issuecomment-3311089233
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-444139-to-release-25.05 origin/release-25.05
cd .worktree/backport-444139-to-release-25.05
git switch --create backport-444139-to-release-25.05
git cherry-pick -x ac516b99e504276d72b6ba61bd24a847048de364
```
