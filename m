From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-clipboard: 2.2.1 -> 2.3.0
Date: Thu, 26 Mar 2026 07:28:32 +0000
Message-ID: <502362.c4132316235@nixpkgs.nixlore.dev>
In-Reply-To: <502362@nixpkgs.nixlore.dev>
References: <502362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502362#issuecomment-4132316235
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-502362-to-release-25.11 origin/release-25.11
cd .worktree/backport-502362-to-release-25.11
git switch --create backport-502362-to-release-25.11
git cherry-pick -x 67ee2c420624d77172c8341c64117937bb0fc442
```
