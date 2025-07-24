From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ci/pinned: update
Date: Thu, 24 Jul 2025 12:11:49 +0000
Message-ID: <427437.c3113225622@nixpkgs.nixlore.dev>
In-Reply-To: <427437@nixpkgs.nixlore.dev>
References: <427437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427437#issuecomment-3113225622
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-427437-to-release-25.05 origin/release-25.05
cd .worktree/backport-427437-to-release-25.05
git switch --create backport-427437-to-release-25.05
git cherry-pick -x 6c47e7d5da028f171def976b0702413eb0ad95a1 62fe01651911043bd3db0add920af3d2935d9869 0f3f710c86878c769e3929692aab58f39cfbc09c ea970ff3bed430c4d447cec8147494b644d1914d 6f5663940c8f7219a96b609cd1a3954e179d6de3 5a0711127cd8b916c3d3128f473388c8c79df0da
```
