From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpng: 1.6.51 -> 1.6.52 (CVE-2025-66293)
Date: Thu, 04 Dec 2025 09:46:30 +0000
Message-ID: <467753.c3611151651@nixpkgs.nixlore.dev>
In-Reply-To: <467753@nixpkgs.nixlore.dev>
References: <467753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467753#issuecomment-3611151651
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.05
git worktree add -d .worktree/backport-467753-to-staging-25.05 origin/staging-25.05
cd .worktree/backport-467753-to-staging-25.05
git switch --create backport-467753-to-staging-25.05
git cherry-pick -x b2a4edc3a2b444f93c85cefd2c82e81be4217b3a
```
