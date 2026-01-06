From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koboldcpp: 1.104 -> 1.105.3
Date: Tue, 06 Jan 2026 09:28:38 +0000
Message-ID: <477125.c3713894405@nixpkgs.nixlore.dev>
In-Reply-To: <477125@nixpkgs.nixlore.dev>
References: <477125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477125#issuecomment-3713894405
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-477125-to-release-25.11 origin/release-25.11
cd .worktree/backport-477125-to-release-25.11
git switch --create backport-477125-to-release-25.11
git cherry-pick -x 88012eed12eb0ea8f0d53bbd5457396e55f77f7a
```
