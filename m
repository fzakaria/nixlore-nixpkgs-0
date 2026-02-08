From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle-completion: 9.3.0 -> 9.3.1
Date: Sun, 08 Feb 2026 01:53:19 +0000
Message-ID: <485490.c3865925612@nixpkgs.nixlore.dev>
In-Reply-To: <485490@nixpkgs.nixlore.dev>
References: <485490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485490#issuecomment-3865925612
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-485490-to-release-25.11 origin/release-25.11
cd .worktree/backport-485490-to-release-25.11
git switch --create backport-485490-to-release-25.11
git cherry-pick -x 5e391965000c2cd92c768ddee9270eab707109e9
```
