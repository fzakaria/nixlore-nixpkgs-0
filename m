From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] floorp-bin: 12.15.2 -> 12.15.4
Date: Sat, 08 Aug 2026 11:17:13 +0000
Message-ID: <539905.c5225861370@nixpkgs.nixlore.dev>
In-Reply-To: <539905@nixpkgs.nixlore.dev>
References: <539905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539905#issuecomment-5225861370
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-539905-to-release-26.05 origin/release-26.05
cd .worktree/backport-539905-to-release-26.05
git switch --create backport-539905-to-release-26.05
git cherry-pick -x 1bd44b7142920adffc766f1fe7291466b10e5ffc
```
