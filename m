From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_webkitgtk=5F6=5F0:_2.50.1_=E2=86=92_2.50.2?=
Date: Sun, 23 Nov 2025 13:56:17 +0000
Message-ID: <463468.c3567981059@nixpkgs.nixlore.dev>
In-Reply-To: <463468@nixpkgs.nixlore.dev>
References: <463468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463468#issuecomment-3567981059
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-463468-to-release-25.05 origin/release-25.05
cd .worktree/backport-463468-to-release-25.05
git switch --create backport-463468-to-release-25.05
git cherry-pick -x 1cc22a05155ee90d0257f11839a34beb08bd730c d5dee06c23230eda72b81efe9e07715859b73ab4
```
