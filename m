From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gemstash: migrate to by name & refactor
Date: Tue, 02 Dec 2025 00:27:55 +0000
Message-ID: <458497.c3599570318@nixpkgs.nixlore.dev>
In-Reply-To: <458497@nixpkgs.nixlore.dev>
References: <458497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458497#issuecomment-3599570318
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-458497-to-release-25.05 origin/release-25.05
cd .worktree/backport-458497-to-release-25.05
git switch --create backport-458497-to-release-25.05
git cherry-pick -x 1b2b5808e8fa29fb698443df961c7465ab4a5db5 02e7276eeeb54e2d9968c2373da6cfb3ac3945bf
```
