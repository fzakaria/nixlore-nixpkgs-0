From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oven-media-engine: 0.20.5 -> 0.21.0
Date: Sun, 18 Oct 2026 08:34:33 +0000
Message-ID: <568755.c6247690007@nixpkgs.nixlore.dev>
In-Reply-To: <568755@nixpkgs.nixlore.dev>
References: <568755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568755#issuecomment-6247690007
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-568755-to-release-26.05 origin/release-26.05
cd .worktree/backport-568755-to-release-26.05
git switch --create backport-568755-to-release-26.05
git cherry-pick -x 538991b52a2f9e36c2c49ec6edb0aae9f93030e5
```
