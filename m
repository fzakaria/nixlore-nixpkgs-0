From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olivetin-3k: 3000.21.0 -> 3000.22.0
Date: Wed, 25 Nov 2026 07:26:05 +0000
Message-ID: <592837.c7155855610@nixpkgs.nixlore.dev>
In-Reply-To: <592837@nixpkgs.nixlore.dev>
References: <592837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592837#issuecomment-7155855610
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-592837-to-release-26.05 origin/release-26.05
cd .worktree/backport-592837-to-release-26.05
git switch --create backport-592837-to-release-26.05
git cherry-pick -x 48eb178098376e6e1469205c93a603c65c4a1cbc
```
