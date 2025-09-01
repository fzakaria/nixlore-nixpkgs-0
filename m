From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] maintainers: drop various / fix github handles
Date: Mon, 01 Sep 2025 06:32:13 +0000
Message-ID: <437078.c3241026776@nixpkgs.nixlore.dev>
In-Reply-To: <437078@nixpkgs.nixlore.dev>
References: <437078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437078#issuecomment-3241026776
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-437078-to-release-25.05 origin/release-25.05
cd .worktree/backport-437078-to-release-25.05
git switch --create backport-437078-to-release-25.05
git cherry-pick -x bfb483e7a72c437097311fc22e3aa8895f27e13b 6eebc51ec200378023bb7eb4722eacba228bd5c4 509cc57ac81855bbfb610ecbd93a8dc9020a724b 63c23752b2d6c5f8330cd75006cdd1e727571fdb 6027a812f9f9d661b7ebcd41a7f7ecb4a811126e 52663dec47aeacb76ae12c04eedd4d8c51e8ec12
```
