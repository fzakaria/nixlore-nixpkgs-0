From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zellij-unwrapped: split out from zellij wrapper
Date: Wed, 03 Jun 2026 16:43:31 +0000
Message-ID: <527096.c4614697467@nixpkgs.nixlore.dev>
In-Reply-To: <527096@nixpkgs.nixlore.dev>
References: <527096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527096#issuecomment-4614697467
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-527096-to-release-26.05 origin/release-26.05
cd .worktree/backport-527096-to-release-26.05
git switch --create backport-527096-to-release-26.05
git cherry-pick -x a5f62e1a28e7cd37807d2bf447dab391e94dbcd2
```
