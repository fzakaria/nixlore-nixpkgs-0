From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnutls: 3.8.13 -> 3.8.14
Date: Mon, 23 Nov 2026 02:45:14 +0000
Message-ID: <590493.c7090184489@nixpkgs.nixlore.dev>
In-Reply-To: <590493@nixpkgs.nixlore.dev>
References: <590493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590493#issuecomment-7090184489
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-590493-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-590493-to-staging-26.05
git switch --create backport-590493-to-staging-26.05
git cherry-pick -x 1daa6b6db203311f8ae923da8cb7a39884e2035d
```
