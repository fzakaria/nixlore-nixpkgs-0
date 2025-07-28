From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-policy-agent: skip test too dependent on go version
Date: Mon, 28 Jul 2025 11:54:42 +0000
Message-ID: <428831.c3126882519@nixpkgs.nixlore.dev>
In-Reply-To: <428831@nixpkgs.nixlore.dev>
References: <428831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428831#issuecomment-3126882519
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-428831-to-release-25.05 origin/release-25.05
cd .worktree/backport-428831-to-release-25.05
git switch --create backport-428831-to-release-25.05
git cherry-pick -x 419622880a89aa83c8f2fe108611b08573564a64
```
