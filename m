From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-mono: Use installFonts hook
Date: Wed, 02 Sep 2026 16:40:14 +0000
Message-ID: <558855.c5513005715@nixpkgs.nixlore.dev>
In-Reply-To: <558855@nixpkgs.nixlore.dev>
References: <558855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558855#issuecomment-5513005715
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-558855-to-release-26.05 origin/release-26.05
cd .worktree/backport-558855-to-release-26.05
git switch --create backport-558855-to-release-26.05
git cherry-pick -x 3bd263d45c39267be8a323d189b2cb1e8d50d322
```
