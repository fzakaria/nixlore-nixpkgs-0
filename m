From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvibrant: 1.2.0-unstable-595.58.03 -> 1.2.1-unstable-610.43.02
Date: Sat, 13 Jun 2026 21:28:03 +0000
Message-ID: <531233.c4699844486@nixpkgs.nixlore.dev>
In-Reply-To: <531233@nixpkgs.nixlore.dev>
References: <531233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531233#issuecomment-4699844486
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-531233-to-release-26.05 origin/release-26.05
cd .worktree/backport-531233-to-release-26.05
git switch --create backport-531233-to-release-26.05
git cherry-pick -x ce3af6b00b62c506cb7b212b6404cf0246c42c46
```
