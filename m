From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot: 4.5-stable -> 4.5.1-stable
Date: Thu, 16 Oct 2025 11:52:15 +0000
Message-ID: <452328.c3410499097@nixpkgs.nixlore.dev>
In-Reply-To: <452328@nixpkgs.nixlore.dev>
References: <452328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452328#issuecomment-3410499097
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-452328-to-release-25.05 origin/release-25.05
cd .worktree/backport-452328-to-release-25.05
git switch --create backport-452328-to-release-25.05
git cherry-pick -x f95dfedb98b7879f259b24096e02d7f72c57e9c3 b306c675381fb696ab30be19aa88de3c9a4003dd
```
