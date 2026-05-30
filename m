From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: fetchFromGitea -> fetchFromCodeberg
Date: Sat, 30 May 2026 12:57:55 +0000
Message-ID: <525942.c4582887827@nixpkgs.nixlore.dev>
In-Reply-To: <525942@nixpkgs.nixlore.dev>
References: <525942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525942#issuecomment-4582887827
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-525942-to-release-25.11 origin/release-25.11
cd .worktree/backport-525942-to-release-25.11
git switch --create backport-525942-to-release-25.11
git cherry-pick -x 2c190b59c1620c23eeec46e9c86a6e1636ae56c2
```
