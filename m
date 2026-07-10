From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pdfding: 1.9.0 -> 1.10.0
Date: Fri, 10 Jul 2026 13:02:31 +0000
Message-ID: <540184.c4935576124@nixpkgs.nixlore.dev>
In-Reply-To: <540184@nixpkgs.nixlore.dev>
References: <540184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540184#issuecomment-4935576124
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-540184-to-release-26.05 origin/release-26.05
cd .worktree/backport-540184-to-release-26.05
git switch --create backport-540184-to-release-26.05
git cherry-pick -x 7694f305d4d9f0263961b00ccec6ed86859ee369 656f072b88e8f1c82b038265232bfade43ae8e97 543ba03fed5bc945da716bfd816386668386296d
```
