From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/treefmt: use wrapper from `pkgs.treefmt`
Date: Sun, 21 Jun 2026 01:48:50 +0000
Message-ID: <530947.c4760589102@nixpkgs.nixlore.dev>
In-Reply-To: <530947@nixpkgs.nixlore.dev>
References: <530947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530947#issuecomment-4760589102
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-530947-to-release-26.05 origin/release-26.05
cd .worktree/backport-530947-to-release-26.05
git switch --create backport-530947-to-release-26.05
git cherry-pick -x d1d4934041426794033573b371786da946d89322 b36cb1bb91ac6b01703ac6bc1e210971fbe6a986
```
