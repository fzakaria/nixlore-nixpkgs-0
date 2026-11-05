From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libressl: use the host CA bundle like openssl
Date: Thu, 05 Nov 2026 12:21:42 +0000
Message-ID: <576513.c6657857786@nixpkgs.nixlore.dev>
In-Reply-To: <576513@nixpkgs.nixlore.dev>
References: <576513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576513#issuecomment-6657857786
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-576513-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-576513-to-staging-26.05
git switch --create backport-576513-to-staging-26.05
git cherry-pick -x f28e4b68bf174604ceda72d63bfdf2453e31396b 9dfc9b9542c6160fa43bbd7717ebd7fc21ab797c
```
