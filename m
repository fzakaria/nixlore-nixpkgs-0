From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inventree: 1.3.5 -> 1.5.5
Date: Sat, 03 Oct 2026 19:50:07 +0000
Message-ID: <565899.c5972876201@nixpkgs.nixlore.dev>
In-Reply-To: <565899@nixpkgs.nixlore.dev>
References: <565899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565899#issuecomment-5972876201
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-565899-to-release-26.05 origin/release-26.05
cd .worktree/backport-565899-to-release-26.05
git switch --create backport-565899-to-release-26.05
git cherry-pick -x a43af5ebdc29932db282f05c54f61606ca0aa0a0 a5c30c8cd18d5f24a742056ce08209289cdfdbea
```
