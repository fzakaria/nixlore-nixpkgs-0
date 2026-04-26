From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wasm-pack: 0.13.1 -> 0.14.0, adopt
Date: Sun, 26 Apr 2026 14:00:47 +0000
Message-ID: <511209.c4322191917@nixpkgs.nixlore.dev>
In-Reply-To: <511209@nixpkgs.nixlore.dev>
References: <511209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511209#issuecomment-4322191917
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-511209-to-release-25.11 origin/release-25.11
cd .worktree/backport-511209-to-release-25.11
git switch --create backport-511209-to-release-25.11
git cherry-pick -x aaa114d63786bbaebfa8e8f0ab303155cc7b24ac 61eb775af1a1db29025dcdc14584713fdff9c0c0
```
