From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] .github/PULL_REQUEST_TEMPLATE: shorten
Date: Fri, 18 Jul 2025 07:15:01 +0000
Message-ID: <425831.c3087615409@nixpkgs.nixlore.dev>
In-Reply-To: <425831@nixpkgs.nixlore.dev>
References: <425831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425831#issuecomment-3087615409
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-425831-to-release-25.05 origin/release-25.05
cd .worktree/backport-425831-to-release-25.05
git switch --create backport-425831-to-release-25.05
git cherry-pick -x d61ece5a95ce92a08b9d7b42568fbacc06ee52d5 0d433c5f7e0af87d9d50292689e7ec595f651348 76dd297d04ace8708199130c4df5812afbd740bc 464e0012d45dd251c579869d43ec9231bb9e9720 7288dfa6c20433fcd57201943d1acee86f46c64a
```
