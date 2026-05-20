From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: may 2026 releases
Date: Wed, 20 May 2026 13:06:51 +0000
Message-ID: <519768.c4498696800@nixpkgs.nixlore.dev>
In-Reply-To: <519768@nixpkgs.nixlore.dev>
References: <519768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519768#issuecomment-4498696800
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-519768-to-release-25.11 origin/release-25.11
cd .worktree/backport-519768-to-release-25.11
git switch --create backport-519768-to-release-25.11
git cherry-pick -x 599ab0fca752c4154931e44442fc30c314b77659 d5b4c38fff983c34f70d31f038a75f51aa75f896 c82bc74bcbdaa3c17b9e6dd453204bbd16f8dfd5 c04a460d199d98cea1ea84ae2d7564b0c658e82e fab3af84d22f3e237218fcec82d7c941ccf295a2 a22d69dd990d9916946846f1e5fe65679596ece4 09e729e4c272763226bb6da4ba417c33310bdfeb fcf72d2db42bb0d9ed1a24bd501e037776bac974
```
