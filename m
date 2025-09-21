From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mu: 1.12.12 -> 1.12.13
Date: Sun, 21 Sep 2025 20:53:37 +0000
Message-ID: <442615.c3316256251@nixpkgs.nixlore.dev>
In-Reply-To: <442615@nixpkgs.nixlore.dev>
References: <442615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442615#issuecomment-3316256251
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-442615-to-release-25.05 origin/release-25.05
cd .worktree/backport-442615-to-release-25.05
git switch --create backport-442615-to-release-25.05
git cherry-pick -x 4fcb5e4845c012046f95409a0c4953692d99b737
```
