From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.multinomials: 2.4.0 -> 2.5.0
Date: Thu, 23 Jul 2026 11:09:41 +0000
Message-ID: <544572.c5057704962@nixpkgs.nixlore.dev>
In-Reply-To: <544572@nixpkgs.nixlore.dev>
References: <544572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544572#issuecomment-5057704962
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-544572-to-release-26.05 origin/release-26.05
cd .worktree/backport-544572-to-release-26.05
git switch --create backport-544572-to-release-26.05
git cherry-pick -x 7ad020afbda2442cf20972d3faf298b3b9ae0dc2
```
