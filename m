From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turtle-build: 0.5.16 -> 0.5.19
Date: Tue, 24 Nov 2026 13:23:55 +0000
Message-ID: <591455.c7132772173@nixpkgs.nixlore.dev>
In-Reply-To: <591455@nixpkgs.nixlore.dev>
References: <591455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591455#issuecomment-7132772173
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-591455-to-release-26.05 origin/release-26.05
cd .worktree/backport-591455-to-release-26.05
git switch --create backport-591455-to-release-26.05
git cherry-pick -x a9d896ebbf57a95d29dddfc2bca2cb1bbb7b9781
```
