From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313: 3.13.8 -> 3.13.9
Date: Wed, 15 Oct 2025 13:31:32 +0000
Message-ID: <452087.c3406469887@nixpkgs.nixlore.dev>
In-Reply-To: <452087@nixpkgs.nixlore.dev>
References: <452087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452087#issuecomment-3406469887
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.05
git worktree add -d .worktree/backport-452087-to-staging-25.05 origin/staging-25.05
cd .worktree/backport-452087-to-staging-25.05
git switch --create backport-452087-to-staging-25.05
git cherry-pick -x f8de5310fb61991a8b01d6a18b1dbea812009da6
```
