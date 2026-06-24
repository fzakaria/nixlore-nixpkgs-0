From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: 11.7.3 -> 11.7.4
Date: Wed, 24 Jun 2026 09:45:18 +0000
Message-ID: <532758.c4787928448@nixpkgs.nixlore.dev>
In-Reply-To: <532758@nixpkgs.nixlore.dev>
References: <532758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532758#issuecomment-4787928448
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-532758-to-release-26.05 origin/release-26.05
cd .worktree/backport-532758-to-release-26.05
git switch --create backport-532758-to-release-26.05
git cherry-pick -x 55bff6b391659a21aa818be51c919553521ba626
```
