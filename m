From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] woodpecker-{agent,cli,server}: 3.13.0 -> 3.14.0
Date: Fri, 01 May 2026 18:30:03 +0000
Message-ID: <515490.c4360938689@nixpkgs.nixlore.dev>
In-Reply-To: <515490@nixpkgs.nixlore.dev>
References: <515490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515490#issuecomment-4360938689
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-515490-to-release-25.11 origin/release-25.11
cd .worktree/backport-515490-to-release-25.11
git switch --create backport-515490-to-release-25.11
git cherry-pick -x c4a13fddf674efb6921a8f5b539044756e74aa27
```
