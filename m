From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redmine: 6.1.2 -> 6.1.3
Date: Fri, 26 Jun 2026 19:21:02 +0000
Message-ID: <535550.c4812729180@nixpkgs.nixlore.dev>
In-Reply-To: <535550@nixpkgs.nixlore.dev>
References: <535550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535550#issuecomment-4812729180
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-535550-to-release-25.11 origin/release-25.11
cd .worktree/backport-535550-to-release-25.11
git switch --create backport-535550-to-release-25.11
git cherry-pick -x aed3cb210c95551dde39bf86751cf79820ad816d
```
