From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tokei: 13.0.0-alpha.8 -> 13.0.0-alpha.9
Date: Tue, 29 Jul 2025 15:24:55 +0000
Message-ID: <429373.c3133027879@nixpkgs.nixlore.dev>
In-Reply-To: <429373@nixpkgs.nixlore.dev>
References: <429373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429373#issuecomment-3133027879
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-429373-to-release-25.05 origin/release-25.05
cd .worktree/backport-429373-to-release-25.05
git switch --create backport-429373-to-release-25.05
git cherry-pick -x d70497532e84c469d0a74a50691e5bcb76209b73
```
