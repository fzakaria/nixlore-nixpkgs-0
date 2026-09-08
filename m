From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.blackfire: 2026.8.6 -> 2026.9.0
Date: Tue, 08 Sep 2026 12:52:15 +0000
Message-ID: <559811.c5585428158@nixpkgs.nixlore.dev>
In-Reply-To: <559811@nixpkgs.nixlore.dev>
References: <559811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559811#issuecomment-5585428158
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-559811-to-release-26.05 origin/release-26.05
cd .worktree/backport-559811-to-release-26.05
git switch --create backport-559811-to-release-26.05
git cherry-pick -x 637e5653c89e5216aacd4d7dfaf5266938370830
```
