From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: fix broken host keytab renewal
Date: Sun, 11 Oct 2026 14:55:11 +0000
Message-ID: <546219.c6110293598@nixpkgs.nixlore.dev>
In-Reply-To: <546219@nixpkgs.nixlore.dev>
References: <546219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546219#issuecomment-6110293598
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-546219-to-release-26.05 origin/release-26.05
cd .worktree/backport-546219-to-release-26.05
git switch --create backport-546219-to-release-26.05
git cherry-pick -x 9dd5cd6ca6661a48f182cd1d9af73786466a43ec
```
