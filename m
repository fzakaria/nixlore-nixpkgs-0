From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: drop lovek323
Date: Wed, 25 Feb 2026 15:28:47 +0000
Message-ID: <491526.c3960091758@nixpkgs.nixlore.dev>
In-Reply-To: <491526@nixpkgs.nixlore.dev>
References: <491526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491526#issuecomment-3960091758
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-491526-to-release-25.11 origin/release-25.11
cd .worktree/backport-491526-to-release-25.11
git switch --create backport-491526-to-release-25.11
git cherry-pick -x 99e6d1bfbbfa71585ca9d1a2523f76d70947f235
```
