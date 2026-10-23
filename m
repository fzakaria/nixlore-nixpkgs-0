From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lyx: 2.5.1 -> 2.5.3
Date: Fri, 23 Oct 2026 07:53:19 +0000
Message-ID: <567595.c6360211001@nixpkgs.nixlore.dev>
In-Reply-To: <567595@nixpkgs.nixlore.dev>
References: <567595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567595#issuecomment-6360211001
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-567595-to-release-26.05 origin/release-26.05
cd .worktree/backport-567595-to-release-26.05
git switch --create backport-567595-to-release-26.05
git cherry-pick -x 2217619e6fbe101d713ab391fd4b87b79f5de721
```
