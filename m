From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hedgedoc: 1.10.8 -> 1.11.0
Date: Thu, 18 Jun 2026 23:34:25 +0000
Message-ID: <533128.c4746987939@nixpkgs.nixlore.dev>
In-Reply-To: <533128@nixpkgs.nixlore.dev>
References: <533128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533128#issuecomment-4746987939
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-533128-to-release-25.11 origin/release-25.11
cd .worktree/backport-533128-to-release-25.11
git switch --create backport-533128-to-release-25.11
git cherry-pick -x 7508e70903b024e8f556a6a28e45bedbf0c283ef
```
