From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: 0.11.17 -> 0.11.19
Date: Wed, 10 Jun 2026 04:43:25 +0000
Message-ID: <530070.c4666603481@nixpkgs.nixlore.dev>
In-Reply-To: <530070@nixpkgs.nixlore.dev>
References: <530070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530070#issuecomment-4666603481
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-530070-to-release-26.05 origin/release-26.05
cd .worktree/backport-530070-to-release-26.05
git switch --create backport-530070-to-release-26.05
git cherry-pick -x 5424cbecfe371dcd7f2704cb4ee1787ac7200107
```
