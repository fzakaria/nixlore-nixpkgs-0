From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qui: 1.12.0 -> 1.13.1
Date: Sun, 01 Feb 2026 11:13:55 +0000
Message-ID: <485159.c3830896829@nixpkgs.nixlore.dev>
In-Reply-To: <485159@nixpkgs.nixlore.dev>
References: <485159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485159#issuecomment-3830896829
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-485159-to-release-25.11 origin/release-25.11
cd .worktree/backport-485159-to-release-25.11
git switch --create backport-485159-to-release-25.11
git cherry-pick -x 35e3a871b5a7f48dab1c42c6cab99e5d631b3035
```
