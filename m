From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams-for-linux: 2.27.0 -> 2.29.0
Date: Thu, 05 Nov 2026 10:53:57 +0000
Message-ID: <583341.c6656161890@nixpkgs.nixlore.dev>
In-Reply-To: <583341@nixpkgs.nixlore.dev>
References: <583341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583341#issuecomment-6656161890
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-583341-to-release-26.05 origin/release-26.05
cd .worktree/backport-583341-to-release-26.05
git switch --create backport-583341-to-release-26.05
git cherry-pick -x 7def6eedffef8894e3fbe6822f9b579d033dfbab
```
