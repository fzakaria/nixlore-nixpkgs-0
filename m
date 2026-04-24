From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lrcget: 1.0.2 -> 2.0.1
Date: Fri, 24 Apr 2026 20:06:11 +0000
Message-ID: <512658.c4315980019@nixpkgs.nixlore.dev>
In-Reply-To: <512658@nixpkgs.nixlore.dev>
References: <512658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512658#issuecomment-4315980019
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-512658-to-release-25.11 origin/release-25.11
cd .worktree/backport-512658-to-release-25.11
git switch --create backport-512658-to-release-25.11
git cherry-pick -x 754fd24d5fc5c211b260ead3dc98b99cb8bc7d96 17ddc89bf2e6285fdc066fee0351d60d5e2b9d07
```
