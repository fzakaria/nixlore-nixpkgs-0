From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor: 0.4.8.19 -> 0.4.8.20
Date: Wed, 12 Nov 2025 11:45:37 +0000
Message-ID: <460824.c3521522479@nixpkgs.nixlore.dev>
In-Reply-To: <460824@nixpkgs.nixlore.dev>
References: <460824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460824#issuecomment-3521522479
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-460824-to-release-25.05 origin/release-25.05
cd .worktree/backport-460824-to-release-25.05
git switch --create backport-460824-to-release-25.05
git cherry-pick -x df64450f7f06efdecd3b96b72fc89e6daf427980
```
