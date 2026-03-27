From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird-latest-bin-unwrapped: 148.0.1 -> 149.0
Date: Fri, 27 Mar 2026 11:46:29 +0000
Message-ID: <503708.c4142030890@nixpkgs.nixlore.dev>
In-Reply-To: <503708@nixpkgs.nixlore.dev>
References: <503708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503708#issuecomment-4142030890
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-503708-to-release-25.11 origin/release-25.11
cd .worktree/backport-503708-to-release-25.11
git switch --create backport-503708-to-release-25.11
git cherry-pick -x 1e2301fe31ffceeea094a117173bfa8a91c946b7
```
