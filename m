From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epic-games-launcher: 0.122.0 -> 0.129.0
Date: Sun, 06 Dec 2026 01:16:19 +0000
Message-ID: <597852.c7449034717@nixpkgs.nixlore.dev>
In-Reply-To: <597852@nixpkgs.nixlore.dev>
References: <597852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597852#issuecomment-7449034717
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-597852-to-release-26.11 origin/release-26.11
cd .worktree/backport-597852-to-release-26.11
git switch --create backport-597852-to-release-26.11
git cherry-pick -x 73bb85d498ef6196000db789cc00eb8a71f5f196
```
