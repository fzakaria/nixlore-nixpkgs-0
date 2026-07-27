From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: 0.10.2 -> 0.11.0
Date: Mon, 27 Jul 2026 16:37:56 +0000
Message-ID: <546262.c5094054184@nixpkgs.nixlore.dev>
In-Reply-To: <546262@nixpkgs.nixlore.dev>
References: <546262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546262#issuecomment-5094054184
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-546262-to-release-26.05 origin/release-26.05
cd .worktree/backport-546262-to-release-26.05
git switch --create backport-546262-to-release-26.05
git cherry-pick -x 5c98447233cc77c56d455500faf2466a16bfef85
```
