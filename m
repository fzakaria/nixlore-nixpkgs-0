From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-auditable: clean up rebuild avoidance
Date: Sun, 12 Jul 2026 22:10:02 +0000
Message-ID: <536134.c4952966677@nixpkgs.nixlore.dev>
In-Reply-To: <536134@nixpkgs.nixlore.dev>
References: <536134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536134#issuecomment-4952966677
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-536134-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-536134-to-staging-26.05
git switch --create backport-536134-to-staging-26.05
git cherry-pick -x cb7ec1e71814d63516992dff2790388d786d721d
```
