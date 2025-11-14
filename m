From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify-player: 0.21.1 -> 0.21.2
Date: Fri, 14 Nov 2025 08:25:26 +0000
Message-ID: <461271.c3531551533@nixpkgs.nixlore.dev>
In-Reply-To: <461271@nixpkgs.nixlore.dev>
References: <461271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461271#issuecomment-3531551533
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-461271-to-release-25.05 origin/release-25.05
cd .worktree/backport-461271-to-release-25.05
git switch --create backport-461271-to-release-25.05
git cherry-pick -x 4b229bec67df0c39868596c90822f419381b3015
```
