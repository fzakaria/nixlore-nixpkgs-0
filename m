From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oauth2-proxy: 7.15.1 -> 7.15.2
Date: Tue, 14 Apr 2026 12:58:17 +0000
Message-ID: <509941.c4244050798@nixpkgs.nixlore.dev>
In-Reply-To: <509941@nixpkgs.nixlore.dev>
References: <509941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509941#issuecomment-4244050798
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-509941-to-release-25.11 origin/release-25.11
cd .worktree/backport-509941-to-release-25.11
git switch --create backport-509941-to-release-25.11
git cherry-pick -x fcd1df509a77dcb7c7d9bf4bc67d1985bc040b1e
```
