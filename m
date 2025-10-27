From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/backport: persist credentials
Date: Mon, 27 Oct 2025 08:09:26 +0000
Message-ID: <456114.c3449984831@nixpkgs.nixlore.dev>
In-Reply-To: <456114@nixpkgs.nixlore.dev>
References: <456114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456114#issuecomment-3449984831
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-456114-to-release-25.05 origin/release-25.05
cd .worktree/backport-456114-to-release-25.05
git switch --create backport-456114-to-release-25.05
git cherry-pick -x 623b33839a5d5f43491ce25a20c30f92cc7549d9
```
