From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-ge-bin: GE-Proton11-5 -> GE-Proton11-6
Date: Thu, 10 Sep 2026 18:32:11 +0000
Message-ID: <561117.c5623545153@nixpkgs.nixlore.dev>
In-Reply-To: <561117@nixpkgs.nixlore.dev>
References: <561117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561117#issuecomment-5623545153
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-561117-to-release-26.05 origin/release-26.05
cd .worktree/backport-561117-to-release-26.05
git switch --create backport-561117-to-release-26.05
git cherry-pick -x 1f12df1d450d8b805dc8addd11fcdbf94aa3a958
```
