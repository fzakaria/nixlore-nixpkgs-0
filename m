From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dopamine: drop electron version pin
Date: Tue, 14 Jul 2026 16:25:55 +0000
Message-ID: <538332.c4971513496@nixpkgs.nixlore.dev>
In-Reply-To: <538332@nixpkgs.nixlore.dev>
References: <538332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538332#issuecomment-4971513496
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-538332-to-release-26.05 origin/release-26.05
cd .worktree/backport-538332-to-release-26.05
git switch --create backport-538332-to-release-26.05
git cherry-pick -x 9c90e8d941d31c3edf0ffcd5cf28c730d9d2e1c5
```
