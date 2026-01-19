From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlc: 1.17.1 -> 1.17.2
Date: Mon, 19 Jan 2026 21:51:38 +0000
Message-ID: <481351.c3770234500@nixpkgs.nixlore.dev>
In-Reply-To: <481351@nixpkgs.nixlore.dev>
References: <481351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481351#issuecomment-3770234500
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-481351-to-release-25.11 origin/release-25.11
cd .worktree/backport-481351-to-release-25.11
git switch --create backport-481351-to-release-25.11
git cherry-pick -x dd75bd74ce9035427a4f7e3306eeaf8aebf7e015
```
