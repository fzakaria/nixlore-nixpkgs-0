From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyradio: 0.9.3.11.27 -> 0.9.3.11.28
Date: Mon, 16 Mar 2026 09:17:59 +0000
Message-ID: <499727.c4066206385@nixpkgs.nixlore.dev>
In-Reply-To: <499727@nixpkgs.nixlore.dev>
References: <499727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499727#issuecomment-4066206385
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-499727-to-release-25.11 origin/release-25.11
cd .worktree/backport-499727-to-release-25.11
git switch --create backport-499727-to-release-25.11
git cherry-pick -x c02e7eb5bc751de8d20326b3cd835ee67064f016
```
