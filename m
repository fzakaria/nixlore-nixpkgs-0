From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: update webpki
Date: Thu, 22 Oct 2026 04:19:34 +0000
Message-ID: <577023.c6332596152@nixpkgs.nixlore.dev>
In-Reply-To: <577023@nixpkgs.nixlore.dev>
References: <577023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577023#issuecomment-6332596152
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-577023-to-release-26.05 origin/release-26.05
cd .worktree/backport-577023-to-release-26.05
git switch --create backport-577023-to-release-26.05
git cherry-pick -x 64d96362a8893ab371e184366e20f16e53a434b5
```
