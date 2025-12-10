From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {osu-lazer,-bin}: 2025.1205.0 -> 2025.1209.0
Date: Wed, 10 Dec 2025 10:13:11 +0000
Message-ID: <469260.c3636333466@nixpkgs.nixlore.dev>
In-Reply-To: <469260@nixpkgs.nixlore.dev>
References: <469260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469260#issuecomment-3636333466
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-469260-to-release-25.05 origin/release-25.05
cd .worktree/backport-469260-to-release-25.05
git switch --create backport-469260-to-release-25.05
git cherry-pick -x f798eeb7f1a23119c8dffd703e412a7793401937 72d5117580bd856c6cf447ee771c2058848cb14a
```
