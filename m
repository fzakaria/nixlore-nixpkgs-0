From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nebula: 1.10.0 -> 1.10.2
Date: Sun, 01 Feb 2026 04:10:57 +0000
Message-ID: <480761.c3830335703@nixpkgs.nixlore.dev>
In-Reply-To: <480761@nixpkgs.nixlore.dev>
References: <480761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480761#issuecomment-3830335703
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-480761-to-release-25.11 origin/release-25.11
cd .worktree/backport-480761-to-release-25.11
git switch --create backport-480761-to-release-25.11
git cherry-pick -x e403c206363f254ffd6531fcd91db012a4d024de bef68582c68b73dff71ac75d84919f6f541cb38c
```
