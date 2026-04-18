From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.py-netgear-plus: 0.5.1 -> 0.6.1
Date: Sat, 18 Apr 2026 10:41:31 +0000
Message-ID: <511027.c4273468334@nixpkgs.nixlore.dev>
In-Reply-To: <511027@nixpkgs.nixlore.dev>
References: <511027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511027#issuecomment-4273468334
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-511027-to-release-25.11 origin/release-25.11
cd .worktree/backport-511027-to-release-25.11
git switch --create backport-511027-to-release-25.11
git cherry-pick -x c7140456d184f88c8ffb66846e49c2909d8b23f7
```
