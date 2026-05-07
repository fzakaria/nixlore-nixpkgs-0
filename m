From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_testing: 7.0-rc7 -> 7.1-rc1
Date: Thu, 07 May 2026 07:52:21 +0000
Message-ID: <514062.c4395211310@nixpkgs.nixlore.dev>
In-Reply-To: <514062@nixpkgs.nixlore.dev>
References: <514062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514062#issuecomment-4395211310
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-514062-to-release-25.11 origin/release-25.11
cd .worktree/backport-514062-to-release-25.11
git switch --create backport-514062-to-release-25.11
git cherry-pick -x be994ce8a873ccf624a26cc3377a51189ce9fc34 103e650eac4600aec7d98728741f85c79a33e461
```
