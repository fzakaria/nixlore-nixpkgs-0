From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-bin-unwrapped: 159.0-1 -> 160.0-1
Date: Wed, 11 Nov 2026 09:50:48 +0000
Message-ID: <586586.c6792645891@nixpkgs.nixlore.dev>
In-Reply-To: <586586@nixpkgs.nixlore.dev>
References: <586586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586586#issuecomment-6792645891
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-586586-to-release-26.05 origin/release-26.05
cd .worktree/backport-586586-to-release-26.05
git switch --create backport-586586-to-release-26.05
git cherry-pick -x 39ce65c4ea6e9f39dd26c4c21c4dc9367e8e0019
```
