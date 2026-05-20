From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mistune: 3.2.0 -> 3.2.1
Date: Wed, 20 May 2026 02:15:00 +0000
Message-ID: <516182.c4493911610@nixpkgs.nixlore.dev>
In-Reply-To: <516182@nixpkgs.nixlore.dev>
References: <516182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516182#issuecomment-4493911610
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-516182-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-516182-to-staging-25.11
git switch --create backport-516182-to-staging-25.11
git cherry-pick -x 3bb0e7fa1f5986b4097710735c04f76348868603
```
