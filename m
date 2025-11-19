From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_tor-browser:_15.0.1_=E2=86=92_15.0.2?=
Date: Wed, 19 Nov 2025 20:10:39 +0000
Message-ID: <463226.c3554451644@nixpkgs.nixlore.dev>
In-Reply-To: <463226@nixpkgs.nixlore.dev>
References: <463226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463226#issuecomment-3554451644
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-463226-to-release-25.05 origin/release-25.05
cd .worktree/backport-463226-to-release-25.05
git switch --create backport-463226-to-release-25.05
git cherry-pick -x 5206863380380c70c66c08eb3df71fb9e6881b60
```
