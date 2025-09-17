From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] various: add maintainer iedame
Date: Wed, 17 Sep 2025 05:35:10 +0000
Message-ID: <443599.c3301374206@nixpkgs.nixlore.dev>
In-Reply-To: <443599@nixpkgs.nixlore.dev>
References: <443599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443599#issuecomment-3301374206
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-443599-to-release-25.05 origin/release-25.05
cd .worktree/backport-443599-to-release-25.05
git switch --create backport-443599-to-release-25.05
git cherry-pick -x 9e687fc583ad9f70f6cb55d50748c7c95feadddb 8701374136e6917d1ec57cdeda586b3a029e4696 112fe4a3f5aae6b0934caf33b13c73afb6bde252 b4724095f569fcf5272e77611a10663fdb4a8118 9a597c77e327c42200e23bb3f2fc1070cf8b0a38 925b7e36fffb94f3cf27f4988bdb15b7ec64ccf8 959ffd1126227334d0cfcf5a4ae9837a357c6d34 90050b625fe8b52b68546274b75ef51cd087ecd3 64ee660f4b0086b709a419f80fad54be25ab42df 6504f54b0febe96128304366f3405ccf05d3f3a7 8cb59e50dea1d3b690462b403cd1f2d878a0cbe6 e6a0ad5e97255062ed68fe221abcfc3218a9f76e
```
