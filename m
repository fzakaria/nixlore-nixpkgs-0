From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpauth: 2.5.4 -> 2.6.4
Date: Thu, 02 Jul 2026 23:55:06 +0000
Message-ID: <536094.c4871395140@nixpkgs.nixlore.dev>
In-Reply-To: <536094@nixpkgs.nixlore.dev>
References: <536094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536094#issuecomment-4871395140
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-536094-to-release-26.05 origin/release-26.05
cd .worktree/backport-536094-to-release-26.05
git switch --create backport-536094-to-release-26.05
git cherry-pick -x 41e50bf5fbba896268ab4c5528557af2db8edcd1
```
