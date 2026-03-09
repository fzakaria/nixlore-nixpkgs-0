From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yubihsm-connector: 3.0.5 -> 3.0.7
Date: Mon, 09 Mar 2026 08:05:43 +0000
Message-ID: <485851.c4021893567@nixpkgs.nixlore.dev>
In-Reply-To: <485851@nixpkgs.nixlore.dev>
References: <485851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485851#issuecomment-4021893567
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-485851-to-release-25.11 origin/release-25.11
cd .worktree/backport-485851-to-release-25.11
git switch --create backport-485851-to-release-25.11
git cherry-pick -x aaa4a6cd5a5ad5ca2d0150396554f95ac4b07957 d2af80bd808191ce22be0a862ae670e084148c27
```
