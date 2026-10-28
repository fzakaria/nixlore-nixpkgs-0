From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.certifi: 2026.07.22 -> 2026.10.23
Date: Wed, 28 Oct 2026 23:37:42 +0000
Message-ID: <580131.c6483569154@nixpkgs.nixlore.dev>
In-Reply-To: <580131@nixpkgs.nixlore.dev>
References: <580131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580131#issuecomment-6483569154
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-580131-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-580131-to-staging-26.05
git switch --create backport-580131-to-staging-26.05
git cherry-pick -x 5ef3345a4800ef30ba03d7b9039dafed34f1fd0d
```
