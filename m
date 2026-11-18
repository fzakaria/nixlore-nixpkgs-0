From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fileseq: init at 3.4.1
Date: Wed, 18 Nov 2026 09:45:19 +0000
Message-ID: <557607.c6974848495@nixpkgs.nixlore.dev>
In-Reply-To: <557607@nixpkgs.nixlore.dev>
References: <557607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557607#issuecomment-6974848495
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-557607-to-release-26.05 origin/release-26.05
cd .worktree/backport-557607-to-release-26.05
git switch --create backport-557607-to-release-26.05
git cherry-pick -x fa213e88e1aa44be72468754173940b7ac20c0bc b4d3b2bc7ca65c99f5a07c14b2173fc6a92ac437
```
