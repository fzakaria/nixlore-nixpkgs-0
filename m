From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stoat-desktop: 1.5.3 -> 1.5.4, fix darwin build
Date: Tue, 03 Nov 2026 13:48:01 +0000
Message-ID: <566249.c6605513543@nixpkgs.nixlore.dev>
In-Reply-To: <566249@nixpkgs.nixlore.dev>
References: <566249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566249#issuecomment-6605513543
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-566249-to-release-26.05 origin/release-26.05
cd .worktree/backport-566249-to-release-26.05
git switch --create backport-566249-to-release-26.05
git cherry-pick -x b54ea29ee187556d047ef8abe8f99c432daaedea d6bc205ac9e1222d964ae6af7bb8df64d08a2d26
```
