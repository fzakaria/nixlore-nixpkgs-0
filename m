From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dulwich: 1.2.15 -> 1.2.17
Date: Mon, 26 Oct 2026 17:39:18 +0000
Message-ID: <575344.c6423103871@nixpkgs.nixlore.dev>
In-Reply-To: <575344@nixpkgs.nixlore.dev>
References: <575344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575344#issuecomment-6423103871
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-575344-to-release-26.05 origin/release-26.05
cd .worktree/backport-575344-to-release-26.05
git switch --create backport-575344-to-release-26.05
git cherry-pick -x 1f3f82d3ffa301d4822586b8c218f414067518f8
```
