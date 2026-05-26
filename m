From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pihole-web: 6.4.1 -> 6.5
Date: Tue, 26 May 2026 16:30:11 +0000
Message-ID: <506373.c4546220394@nixpkgs.nixlore.dev>
In-Reply-To: <506373@nixpkgs.nixlore.dev>
References: <506373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506373#issuecomment-4546220394
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-506373-to-release-26.05 origin/release-26.05
cd .worktree/backport-506373-to-release-26.05
git switch --create backport-506373-to-release-26.05
git cherry-pick -x d12f36bf2189015c0874459ae42f4c1a1f1d51ea
```
