From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockpit-files: 43 -> 45
Date: Sun, 27 Sep 2026 11:40:41 +0000
Message-ID: <560113.c5855505821@nixpkgs.nixlore.dev>
In-Reply-To: <560113@nixpkgs.nixlore.dev>
References: <560113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560113#issuecomment-5855505821
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-560113-to-release-26.05 origin/release-26.05
cd .worktree/backport-560113-to-release-26.05
git switch --create backport-560113-to-release-26.05
git cherry-pick -x 41ba158543cef46a68180d0943d87ceecda7e6a3
```
