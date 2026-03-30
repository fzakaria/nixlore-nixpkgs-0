From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmg: 0.8.8 -> 0.8.9, fix build
Date: Mon, 30 Mar 2026 03:35:17 +0000
Message-ID: <503038.c4151932915@nixpkgs.nixlore.dev>
In-Reply-To: <503038@nixpkgs.nixlore.dev>
References: <503038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503038#issuecomment-4151932915
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-503038-to-release-25.11 origin/release-25.11
cd .worktree/backport-503038-to-release-25.11
git switch --create backport-503038-to-release-25.11
git cherry-pick -x 28923d5072f76ef8296ce1165b626ac654ba5a3b 41326ad76f7e62d38a64c4e9f06930ed29175889
```
