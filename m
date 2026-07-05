From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] acl: 2.3.2 -> 2.4.0
Date: Sun, 05 Jul 2026 08:29:55 +0000
Message-ID: <536757.c4885392226@nixpkgs.nixlore.dev>
In-Reply-To: <536757@nixpkgs.nixlore.dev>
References: <536757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536757#issuecomment-4885392226
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-536757-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-536757-to-staging-26.05
git switch --create backport-536757-to-staging-26.05
git cherry-pick -x 3e9573a974855d064f8ec0d7a96e7bf800da67f7 61bf491213fb6da0b7067d1ed0c4a642e0104519
```
