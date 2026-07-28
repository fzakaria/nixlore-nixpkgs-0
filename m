From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: 8.1.4087.55 -> 8.1.4087.58
Date: Tue, 28 Jul 2026 09:12:40 +0000
Message-ID: <546453.c5102196745@nixpkgs.nixlore.dev>
In-Reply-To: <546453@nixpkgs.nixlore.dev>
References: <546453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546453#issuecomment-5102196745
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-546453-to-release-26.05 origin/release-26.05
cd .worktree/backport-546453-to-release-26.05
git switch --create backport-546453-to-release-26.05
git cherry-pick -x 95592cab2e6ac2d1c59f0df04c01ccf69ff61580
```
