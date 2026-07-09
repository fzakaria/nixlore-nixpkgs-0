From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dashy-ui: 4.3.11 -> 4.4.2
Date: Thu, 09 Jul 2026 19:16:26 +0000
Message-ID: <539968.c4928692611@nixpkgs.nixlore.dev>
In-Reply-To: <539968@nixpkgs.nixlore.dev>
References: <539968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539968#issuecomment-4928692611
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-539968-to-release-26.05 origin/release-26.05
cd .worktree/backport-539968-to-release-26.05
git switch --create backport-539968-to-release-26.05
git cherry-pick -x 27b37b86416972a5ea4ccd43289f08941334dcda
```
