From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-ffmpeg: 7.1.4-1 -> 7.1.4-3
Date: Tue, 09 Jun 2026 07:46:57 +0000
Message-ID: <529434.c4657403123@nixpkgs.nixlore.dev>
In-Reply-To: <529434@nixpkgs.nixlore.dev>
References: <529434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529434#issuecomment-4657403123
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-529434-to-release-26.05 origin/release-26.05
cd .worktree/backport-529434-to-release-26.05
git switch --create backport-529434-to-release-26.05
git cherry-pick -x dd8a591b2d7230b14fb46621305cb1f527805dc5
```
