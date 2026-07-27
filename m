From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.datamodel-code-generator: 0.68.1 -> 0.71.0
Date: Mon, 27 Jul 2026 21:52:41 +0000
Message-ID: <546325.c5097216333@nixpkgs.nixlore.dev>
In-Reply-To: <546325@nixpkgs.nixlore.dev>
References: <546325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546325#issuecomment-5097216333
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-546325-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-546325-to-staging-26.05
git switch --create backport-546325-to-staging-26.05
git cherry-pick -x 2cd3018868fd4766b709b5b65c1c18adbf06076d
```
