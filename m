From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freelens-bin: 1.8.0 -> 1.8.1
Date: Sun, 01 Mar 2026 09:15:20 +0000
Message-ID: <490326.c3979552580@nixpkgs.nixlore.dev>
In-Reply-To: <490326@nixpkgs.nixlore.dev>
References: <490326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490326#issuecomment-3979552580
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-490326-to-release-25.11 origin/release-25.11
cd .worktree/backport-490326-to-release-25.11
git switch --create backport-490326-to-release-25.11
git cherry-pick -x a6f982ca3113338e66fa8b783f09a7a70b380bf4
```
