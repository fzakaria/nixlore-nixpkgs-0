From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spaceship-prompt: 4.22.1 -> 4.22.3
Date: Mon, 08 Jun 2026 14:19:56 +0000
Message-ID: <519791.c4649935479@nixpkgs.nixlore.dev>
In-Reply-To: <519791@nixpkgs.nixlore.dev>
References: <519791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519791#issuecomment-4649935479
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-519791-to-release-25.11 origin/release-25.11
cd .worktree/backport-519791-to-release-25.11
git switch --create backport-519791-to-release-25.11
git cherry-pick -x 836596790cae2c21fef9b1e6723fb2da7e836d32
```
