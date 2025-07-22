From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haxor-news: unstable-2020-10-20 -> unstable-2022-04-22
Date: Tue, 22 Jul 2025 08:56:46 +0000
Message-ID: <427340.c3101737194@nixpkgs.nixlore.dev>
In-Reply-To: <427340@nixpkgs.nixlore.dev>
References: <427340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427340#issuecomment-3101737194
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-427340-to-release-25.05 origin/release-25.05
cd .worktree/backport-427340-to-release-25.05
git switch --create backport-427340-to-release-25.05
git cherry-pick -x d6966c3ef22eb2bfbb4c72600fc85ad74deb7a9a
```
