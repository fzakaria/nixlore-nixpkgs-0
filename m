From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deezer-desktop: 7.1.120 -> 7.1.140
Date: Thu, 09 Apr 2026 14:12:39 +0000
Message-ID: <508294.c4214917921@nixpkgs.nixlore.dev>
In-Reply-To: <508294@nixpkgs.nixlore.dev>
References: <508294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508294#issuecomment-4214917921
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-508294-to-release-25.11 origin/release-25.11
cd .worktree/backport-508294-to-release-25.11
git switch --create backport-508294-to-release-25.11
git cherry-pick -x fb31a51f8cb28815f3674dd19d044e17a0e9bedf
```
