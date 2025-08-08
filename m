From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313: 3.13.5 -> 3.13.6
Date: Fri, 08 Aug 2025 02:06:06 +0000
Message-ID: <431722.c3166339567@nixpkgs.nixlore.dev>
In-Reply-To: <431722@nixpkgs.nixlore.dev>
References: <431722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431722#issuecomment-3166339567
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.05
git worktree add -d .worktree/backport-431722-to-staging-25.05 origin/staging-25.05
cd .worktree/backport-431722-to-staging-25.05
git switch --create backport-431722-to-staging-25.05
git cherry-pick -x 838a7bde50103c2622d47099863005ecf8527b82
```
