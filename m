From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libssh: 0.11.3 -> 0.11.4
Date: Sat, 21 Mar 2026 10:08:31 +0000
Message-ID: <500372.c4102993812@nixpkgs.nixlore.dev>
In-Reply-To: <500372@nixpkgs.nixlore.dev>
References: <500372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500372#issuecomment-4102993812
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-500372-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-500372-to-staging-25.11
git switch --create backport-500372-to-staging-25.11
git cherry-pick -x c182d8a22747f3ba2f094ef7591b0e31b3f0fc45
```
