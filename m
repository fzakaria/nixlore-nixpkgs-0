From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghgrab: 1.3.2 -> 2.0.1
Date: Thu, 21 May 2026 03:54:41 +0000
Message-ID: <522238.c4504640169@nixpkgs.nixlore.dev>
In-Reply-To: <522238@nixpkgs.nixlore.dev>
References: <522238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522238#issuecomment-4504640169
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-522238-to-release-25.11 origin/release-25.11
cd .worktree/backport-522238-to-release-25.11
git switch --create backport-522238-to-release-25.11
git cherry-pick -x ce84c17797aeee9b57ef0e842ef0a622a33c4330
```
