From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] outline: 0.87.3 -> 0.87.4
Date: Wed, 24 Sep 2025 09:52:58 +0000
Message-ID: <444287.c3327517966@nixpkgs.nixlore.dev>
In-Reply-To: <444287@nixpkgs.nixlore.dev>
References: <444287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444287#issuecomment-3327517966
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-444287-to-release-25.05 origin/release-25.05
cd .worktree/backport-444287-to-release-25.05
git switch --create backport-444287-to-release-25.05
git cherry-pick -x 16edd8604c9165531b63ef9991bb79ab9b76a91d 8073392362ad5688ce0180e3de24c7a906b453f9 5daa3ed06842d1e7dbd9465ea5d857f3c950e425
```
