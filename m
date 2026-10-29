From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurial: refactor recipe using `finalAttrs`
Date: Thu, 29 Oct 2026 18:00:11 +0000
Message-ID: <519108.c6504437368@nixpkgs.nixlore.dev>
In-Reply-To: <519108@nixpkgs.nixlore.dev>
References: <519108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519108#issuecomment-6504437368
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-519108-to-release-26.05 origin/release-26.05
cd .worktree/backport-519108-to-release-26.05
git switch --create backport-519108-to-release-26.05
git cherry-pick -x 098a3ba1fb2354240d76e0cdb8dcc7131d2241c0
```
