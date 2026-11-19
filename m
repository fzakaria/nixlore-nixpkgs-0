From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-beta: drop; firefox-devedition: remove me as maintainer
Date: Thu, 19 Nov 2026 14:12:21 +0000
Message-ID: <567849.c7011577470@nixpkgs.nixlore.dev>
In-Reply-To: <567849@nixpkgs.nixlore.dev>
References: <567849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567849#issuecomment-7011577470
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-567849-to-release-26.05 origin/release-26.05
cd .worktree/backport-567849-to-release-26.05
git switch --create backport-567849-to-release-26.05
git cherry-pick -x 451b949673e842acaddfa0c3eeee9998cb23c06a 1f427c337d027382e3125a1f40804bfd8abe8841
```
