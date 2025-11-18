From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gotosocial: 0.20.1 -> 0.20.2, add cherrykitten to maintainers
Date: Tue, 18 Nov 2025 14:59:28 +0000
Message-ID: <462615.c3548014820@nixpkgs.nixlore.dev>
In-Reply-To: <462615@nixpkgs.nixlore.dev>
References: <462615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462615#issuecomment-3548014820
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-462615-to-release-25.05 origin/release-25.05
cd .worktree/backport-462615-to-release-25.05
git switch --create backport-462615-to-release-25.05
git cherry-pick -x af7c0c464e7670a159faddc7da632dffb474f2e5 4a07060d0c579984da886be3b3bd499bfcedf4ea
```
