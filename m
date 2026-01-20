From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: improve policy configuration
Date: Tue, 20 Jan 2026 07:33:39 +0000
Message-ID: <477377.c3771439540@nixpkgs.nixlore.dev>
In-Reply-To: <477377@nixpkgs.nixlore.dev>
References: <477377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477377#issuecomment-3771439540
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-477377-to-release-25.11 origin/release-25.11
cd .worktree/backport-477377-to-release-25.11
git switch --create backport-477377-to-release-25.11
git cherry-pick -x df7f2ece0f71253df508a1b1d65b7d7a4ef22f5c
```
