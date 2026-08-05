From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openclaw: 2026.6.5 -> 2026.6.11
Date: Wed, 05 Aug 2026 01:20:12 +0000
Message-ID: <538045.c5186430345@nixpkgs.nixlore.dev>
In-Reply-To: <538045@nixpkgs.nixlore.dev>
References: <538045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538045#issuecomment-5186430345
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-538045-to-release-26.05 origin/release-26.05
cd .worktree/backport-538045-to-release-26.05
git switch --create backport-538045-to-release-26.05
git cherry-pick -x 76e06eb280074fe90055517b51b839b52bb4afd1
```
