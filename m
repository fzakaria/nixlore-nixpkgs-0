From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.turbohtml: 1.15.4 -> 1.15.10
Date: Wed, 11 Nov 2026 16:47:07 +0000
Message-ID: <586766.c6801739379@nixpkgs.nixlore.dev>
In-Reply-To: <586766@nixpkgs.nixlore.dev>
References: <586766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586766#issuecomment-6801739379
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-586766-to-release-26.05 origin/release-26.05
cd .worktree/backport-586766-to-release-26.05
git switch --create backport-586766-to-release-26.05
git cherry-pick -x e0a153a6eb805045b51f7077263e462b129d0044
```
