From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird-140: drop
Date: Fri, 09 Oct 2026 08:22:26 +0000
Message-ID: <571935.c6077240600@nixpkgs.nixlore.dev>
In-Reply-To: <571935@nixpkgs.nixlore.dev>
References: <571935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571935#issuecomment-6077240600
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-571935-to-release-26.05 origin/release-26.05
cd .worktree/backport-571935-to-release-26.05
git switch --create backport-571935-to-release-26.05
git cherry-pick -x 7a59fe20d02357a4b1ac4deb7b5554be47d581b4
```
