From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seaweedfs: 4.34 -> 4.36
Date: Fri, 26 Jun 2026 12:20:58 +0000
Message-ID: <535614.c4809514849@nixpkgs.nixlore.dev>
In-Reply-To: <535614@nixpkgs.nixlore.dev>
References: <535614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535614#issuecomment-4809514849
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-535614-to-release-26.05 origin/release-26.05
cd .worktree/backport-535614-to-release-26.05
git switch --create backport-535614-to-release-26.05
git cherry-pick -x 446b715ee13de4babc601d8f38150891b46c68a7
```
