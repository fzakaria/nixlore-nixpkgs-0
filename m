From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: remove srxl
Date: Tue, 30 Sep 2025 15:02:23 +0000
Message-ID: <447406.c3352635575@nixpkgs.nixlore.dev>
In-Reply-To: <447406@nixpkgs.nixlore.dev>
References: <447406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447406#issuecomment-3352635575
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-447406-to-release-25.05 origin/release-25.05
cd .worktree/backport-447406-to-release-25.05
git switch --create backport-447406-to-release-25.05
git cherry-pick -x 6d7ea3cf45c22793a56a0b02f633b34877e2191a
```
