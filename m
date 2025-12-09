From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] argc: add progrm_jarvis to maintainers
Date: Tue, 09 Dec 2025 02:31:28 +0000
Message-ID: <469053.c3629935326@nixpkgs.nixlore.dev>
In-Reply-To: <469053@nixpkgs.nixlore.dev>
References: <469053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469053#issuecomment-3629935326
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-469053-to-release-25.05 origin/release-25.05
cd .worktree/backport-469053-to-release-25.05
git switch --create backport-469053-to-release-25.05
git cherry-pick -x 9f992822cb799db9e0315728d7b00448477a3bec 4a235ebf76f85f7eb4b8987b3388a5686ac4497d 78a846953082d8fe4bc80d80fcc016273e8e0a44
```
