From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django_5: 5.2.11 -> 5.2.12
Date: Wed, 04 Mar 2026 18:46:47 +0000
Message-ID: <496378.c3999464094@nixpkgs.nixlore.dev>
In-Reply-To: <496378@nixpkgs.nixlore.dev>
References: <496378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496378#issuecomment-3999464094
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-496378-to-release-25.11 origin/release-25.11
cd .worktree/backport-496378-to-release-25.11
git switch --create backport-496378-to-release-25.11
git cherry-pick -x 8127745fe0cd5a49f355711907dd73f52b5cd75c
```
