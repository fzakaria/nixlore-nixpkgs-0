From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghostty{,-bin}: 1.3.0 -> 1.3.1
Date: Fri, 13 Mar 2026 21:05:57 +0000
Message-ID: <499609.c4057985439@nixpkgs.nixlore.dev>
In-Reply-To: <499609@nixpkgs.nixlore.dev>
References: <499609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499609#issuecomment-4057985439
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-499609-to-release-25.11 origin/release-25.11
cd .worktree/backport-499609-to-release-25.11
git switch --create backport-499609-to-release-25.11
git cherry-pick -x dc3ec96f10ee048da2ffa6e5569640aad232feee cf290e1f34b989c9050fba3d5cde987bc1426f07 227008f8401e111a0bc784c846ed870bedfaec13
```
