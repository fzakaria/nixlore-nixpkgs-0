From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] telegram-desktop: 6.9.3 -> 7.0.2
Date: Mon, 20 Jul 2026 15:54:34 +0000
Message-ID: <541925.c5024259933@nixpkgs.nixlore.dev>
In-Reply-To: <541925@nixpkgs.nixlore.dev>
References: <541925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541925#issuecomment-5024259933
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-541925-to-release-26.05 origin/release-26.05
cd .worktree/backport-541925-to-release-26.05
git switch --create backport-541925-to-release-26.05
git cherry-pick -x 5593668485bc49182c814d702916344a48a1ffa5 31bb89d4aba477a3a55f9729a7acc0942ad6d3c7 7a1e08848272dd812f13545fcf12fa6f7cfd3066 2f1666002cc49043e81d38f6bbefa71473fd9506
```
