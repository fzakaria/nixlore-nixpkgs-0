From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signal-desktop-bin: drop
Date: Mon, 02 Mar 2026 17:18:09 +0000
Message-ID: <495837.c3985750063@nixpkgs.nixlore.dev>
In-Reply-To: <495837@nixpkgs.nixlore.dev>
References: <495837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495837#issuecomment-3985750063
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-495837-to-release-25.11 origin/release-25.11
cd .worktree/backport-495837-to-release-25.11
git switch --create backport-495837-to-release-25.11
git cherry-pick -x 6ec1a9d74701242d246874ec6403f00ea2b37d5a 10e771b751ab24783f9818d983cc09ea4c2ba0fc
```
