From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qt6: 6.9.2 -> 6.9.3
Date: Sat, 04 Oct 2025 10:35:00 +0000
Message-ID: <448500.c3368111001@nixpkgs.nixlore.dev>
In-Reply-To: <448500@nixpkgs.nixlore.dev>
References: <448500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448500#issuecomment-3368111001
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.05
git worktree add -d .worktree/backport-448500-to-staging-25.05 origin/staging-25.05
cd .worktree/backport-448500-to-staging-25.05
git switch --create backport-448500-to-staging-25.05
git cherry-pick -x 3de7af93a564800c009959ae78a7761eaf8ff7fb 631c6a2ff2f69bdeb5fad7f33f90d8a02374bb1d cd7c4411238fe52f06b397a15c7ae8710a73968a cb4a36487c8bfb7a0ac51117cb821f16b2f3c787 3480dcebd5e0788be8ad50dd71f5b916987751d3
```
