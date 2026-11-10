From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgpool: 4.7.2 -> 4.7.3
Date: Tue, 10 Nov 2026 10:32:15 +0000
Message-ID: <568243.c6765065769@nixpkgs.nixlore.dev>
In-Reply-To: <568243@nixpkgs.nixlore.dev>
References: <568243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568243#issuecomment-6765065769
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-568243-to-release-26.05 origin/release-26.05
cd .worktree/backport-568243-to-release-26.05
git switch --create backport-568243-to-release-26.05
git cherry-pick -x 0cf206ede8612ee1bc585ff2ad2218c3f24e1ce6
```
