From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyradio: 0.9.3.11.25 -> 0.9.3.11.27
Date: Mon, 09 Feb 2026 13:35:17 +0000
Message-ID: <488190.c3871749447@nixpkgs.nixlore.dev>
In-Reply-To: <488190@nixpkgs.nixlore.dev>
References: <488190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488190#issuecomment-3871749447
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-488190-to-release-25.11 origin/release-25.11
cd .worktree/backport-488190-to-release-25.11
git switch --create backport-488190-to-release-25.11
git cherry-pick -x bfd63a7d4ca3cd02e158251e8b38ce7362960a39
```
