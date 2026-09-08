From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umami: 3.2.0 -> 3.3.1
Date: Tue, 08 Sep 2026 13:14:52 +0000
Message-ID: <554406.c5585720863@nixpkgs.nixlore.dev>
In-Reply-To: <554406@nixpkgs.nixlore.dev>
References: <554406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554406#issuecomment-5585720863
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-554406-to-release-26.05 origin/release-26.05
cd .worktree/backport-554406-to-release-26.05
git switch --create backport-554406-to-release-26.05
git cherry-pick -x 65dcd01ab6a75208ddfe05c5a8dfb4e54b3a61bc
```
