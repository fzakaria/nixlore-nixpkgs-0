From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: fix read past NUL
Date: Wed, 05 Aug 2026 03:45:03 +0000
Message-ID: <541663.c5187286264@nixpkgs.nixlore.dev>
In-Reply-To: <541663@nixpkgs.nixlore.dev>
References: <541663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541663#issuecomment-5187286264
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-541663-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-541663-to-staging-26.05
git switch --create backport-541663-to-staging-26.05
git cherry-pick -x d75cae80fa4ab7b5f6f39ddcbbbfbaa1a9183d81
```
