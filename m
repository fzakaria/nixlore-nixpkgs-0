From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: 1.16.4 -> 1.16.6
Date: Sat, 11 Apr 2026 21:41:16 +0000
Message-ID: <508601.c4230228462@nixpkgs.nixlore.dev>
In-Reply-To: <508601@nixpkgs.nixlore.dev>
References: <508601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508601#issuecomment-4230228462
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-508601-to-release-25.11 origin/release-25.11
cd .worktree/backport-508601-to-release-25.11
git switch --create backport-508601-to-release-25.11
git cherry-pick -x 4c6e3a214f1ac238da025e5f69f3149295f265c9
```
