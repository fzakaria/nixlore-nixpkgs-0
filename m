From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.nix_2_31: 2.31.2 -> 2.31.3
Date: Sat, 17 Jan 2026 19:49:07 +0000
Message-ID: <478158.c3764264574@nixpkgs.nixlore.dev>
In-Reply-To: <478158@nixpkgs.nixlore.dev>
References: <478158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478158#issuecomment-3764264574
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-478158-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-478158-to-staging-25.11
git switch --create backport-478158-to-staging-25.11
git cherry-pick -x a4ef4c189ca6a336cb3e7b7c0e6cc551a6d764c9
```
