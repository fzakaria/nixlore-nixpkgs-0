From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teleport_16: 16.5.16 -> 16.5.18; teleport_17: 17.7.5 -> 17.7.8; teleport_18: 18.2.2 -> 18.3.1
Date: Thu, 06 Nov 2025 20:16:19 +0000
Message-ID: <458964.c3499230077@nixpkgs.nixlore.dev>
In-Reply-To: <458964@nixpkgs.nixlore.dev>
References: <458964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458964#issuecomment-3499230077
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-458964-to-release-25.05 origin/release-25.05
cd .worktree/backport-458964-to-release-25.05
git switch --create backport-458964-to-release-25.05
git cherry-pick -x af8ff991c2fa73642dee8e336ac08e44b06a7ef4
```
