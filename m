From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.98.8 -> 1.98.9
Date: Sat, 25 Jul 2026 01:54:06 +0000
Message-ID: <545359.c5076174939@nixpkgs.nixlore.dev>
In-Reply-To: <545359@nixpkgs.nixlore.dev>
References: <545359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545359#issuecomment-5076174939
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-545359-to-release-26.05 origin/release-26.05
cd .worktree/backport-545359-to-release-26.05
git switch --create backport-545359-to-release-26.05
git cherry-pick -x cf8f9a948b90e9f579dedfb01d355aa7189d3df5
```
