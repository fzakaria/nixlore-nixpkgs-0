From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discord: rehaul update script
Date: Wed, 26 Nov 2025 15:14:44 +0000
Message-ID: <464409.c3581782073@nixpkgs.nixlore.dev>
In-Reply-To: <464409@nixpkgs.nixlore.dev>
References: <464409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464409#issuecomment-3581782073
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-464409-to-release-25.05 origin/release-25.05
cd .worktree/backport-464409-to-release-25.05
git switch --create backport-464409-to-release-25.05
git cherry-pick -x ec1d2d44e684a32ed9c444a8b9dadcefbfc8ab0a ef16b72d684e35deb22d2a07532ed051363ee104
```
