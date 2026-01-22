From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libblake3: 1.8.2 -> 1.8.3
Date: Thu, 22 Jan 2026 13:29:07 +0000
Message-ID: <478473.c3784425378@nixpkgs.nixlore.dev>
In-Reply-To: <478473@nixpkgs.nixlore.dev>
References: <478473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478473#issuecomment-3784425378
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-478473-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-478473-to-staging-25.11
git switch --create backport-478473-to-staging-25.11
git cherry-pick -x a873a84e6082f9e51348b1e48c3dcef20875ee4b
```
