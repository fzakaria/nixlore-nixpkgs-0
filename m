From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nushell: eMudhra fixes
Date: Wed, 21 Oct 2026 17:02:22 +0000
Message-ID: <576512.c6321755699@nixpkgs.nixlore.dev>
In-Reply-To: <576512@nixpkgs.nixlore.dev>
References: <576512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576512#issuecomment-6321755699
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-576512-to-release-26.05 origin/release-26.05
cd .worktree/backport-576512-to-release-26.05
git switch --create backport-576512-to-release-26.05
git cherry-pick -x 12b92890b34d8e10b82f63ea3576a07400b5afc1 f25a239fa4cb9b0ebe64b35cca7b72695e86aa04
```
