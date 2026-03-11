From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nemorosa: 0.4.1 -> 0.4.3
Date: Wed, 11 Mar 2026 16:37:52 +0000
Message-ID: <498779.c4040530163@nixpkgs.nixlore.dev>
In-Reply-To: <498779@nixpkgs.nixlore.dev>
References: <498779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498779#issuecomment-4040530163
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-498779-to-release-25.11 origin/release-25.11
cd .worktree/backport-498779-to-release-25.11
git switch --create backport-498779-to-release-25.11
git cherry-pick -x 0d61b7fbc837c38f0612826cf5fed988578be3ab
```
