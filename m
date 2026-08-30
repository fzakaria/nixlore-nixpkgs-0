From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crossplane-cli: 2.4.1 -> 2.5.0
Date: Sun, 30 Aug 2026 09:13:06 +0000
Message-ID: <556556.c5467823010@nixpkgs.nixlore.dev>
In-Reply-To: <556556@nixpkgs.nixlore.dev>
References: <556556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556556#issuecomment-5467823010
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-556556-to-release-26.05 origin/release-26.05
cd .worktree/backport-556556-to-release-26.05
git switch --create backport-556556-to-release-26.05
git cherry-pick -x 474d9629678aa07a03f44a164da952ff463f3f7e
```
