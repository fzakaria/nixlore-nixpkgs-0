From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] whisparr_3: init at 3.6.2-release.1727
Date: Tue, 06 Oct 2026 22:04:03 +0000
Message-ID: <541612.c6026288016@nixpkgs.nixlore.dev>
In-Reply-To: <541612@nixpkgs.nixlore.dev>
References: <541612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541612#issuecomment-6026288016
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-541612-to-release-26.05 origin/release-26.05
cd .worktree/backport-541612-to-release-26.05
git switch --create backport-541612-to-release-26.05
git cherry-pick -x 5db2eff14aa6c7d0b4762f167205ddca5848d7ad 832b0990f63a345b0bf4641449489e6a0df8fe75 93518c0ad38ede30dfdda789b90dad17d12074a8
```
