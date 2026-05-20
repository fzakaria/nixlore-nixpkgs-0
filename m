From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: 4.5.9 -> 4.5.10
Date: Wed, 20 May 2026 14:29:36 +0000
Message-ID: <522243.c4499413479@nixpkgs.nixlore.dev>
In-Reply-To: <522243@nixpkgs.nixlore.dev>
References: <522243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522243#issuecomment-4499413479
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-522243-to-release-25.11 origin/release-25.11
cd .worktree/backport-522243-to-release-25.11
git switch --create backport-522243-to-release-25.11
git cherry-pick -x 7e167be40691fd20e906924052382da64839e5b1
```
