From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbox: 1.4.8 -> 1.4.10
Date: Sun, 21 Jun 2026 17:12:26 +0000
Message-ID: <533892.c4762701829@nixpkgs.nixlore.dev>
In-Reply-To: <533892@nixpkgs.nixlore.dev>
References: <533892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533892#issuecomment-4762701829
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-533892-to-release-26.05 origin/release-26.05
cd .worktree/backport-533892-to-release-26.05
git switch --create backport-533892-to-release-26.05
git cherry-pick -x 4132d37c4d7b94b0951fd2a03d3db12805bca481
```
