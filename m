From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bark-server: 2.3.3 -> 2.3.4
Date: Sat, 28 Feb 2026 11:32:16 +0000
Message-ID: <495126.c3977038822@nixpkgs.nixlore.dev>
In-Reply-To: <495126@nixpkgs.nixlore.dev>
References: <495126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495126#issuecomment-3977038822
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-495126-to-release-25.11 origin/release-25.11
cd .worktree/backport-495126-to-release-25.11
git switch --create backport-495126-to-release-25.11
git cherry-pick -x cd96aeee53781b467aeffc98b30c1d381e7a5cc2
```
