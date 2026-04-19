From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_prometheus:_3.10.0_=E2=86=92_3.11.2?=
Date: Sun, 19 Apr 2026 19:01:16 +0000
Message-ID: <510020.c4276597867@nixpkgs.nixlore.dev>
In-Reply-To: <510020@nixpkgs.nixlore.dev>
References: <510020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510020#issuecomment-4276597867
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-510020-to-release-25.11 origin/release-25.11
cd .worktree/backport-510020-to-release-25.11
git switch --create backport-510020-to-release-25.11
git cherry-pick -x bef8e3b8ecb0957038b894f4989db0a11af4f034
```
