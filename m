From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickemu: 4.9.7-unstable-2025-12-28 -> 4.9.9
Date: Sat, 28 Feb 2026 21:02:38 +0000
Message-ID: <483663.c3977827519@nixpkgs.nixlore.dev>
In-Reply-To: <483663@nixpkgs.nixlore.dev>
References: <483663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483663#issuecomment-3977827519
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-483663-to-release-25.11 origin/release-25.11
cd .worktree/backport-483663-to-release-25.11
git switch --create backport-483663-to-release-25.11
git cherry-pick -x a3957b7bf65679eaa6191a084b3359da72e170b7
```
