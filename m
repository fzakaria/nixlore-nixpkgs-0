From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/feishin: init module
Date: Mon, 03 Aug 2026 18:16:33 +0000
Message-ID: <545362.c5170119804@nixpkgs.nixlore.dev>
In-Reply-To: <545362@nixpkgs.nixlore.dev>
References: <545362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545362#issuecomment-5170119804
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-545362-to-release-26.05 origin/release-26.05
cd .worktree/backport-545362-to-release-26.05
git switch --create backport-545362-to-release-26.05
git cherry-pick -x 1f6a4dde7550d8a967c4ea6bed4e87be0a25b40f fca2615fa3dfa2b64d8043371480e611f25cd87b
```
