From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn-berry-fetcher: vendor in libzip patch
Date: Thu, 18 Dec 2025 10:47:07 +0000
Message-ID: <471771.c3669654230@nixpkgs.nixlore.dev>
In-Reply-To: <471771@nixpkgs.nixlore.dev>
References: <471771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471771#issuecomment-3669654230
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-471771-to-release-25.11 origin/release-25.11
cd .worktree/backport-471771-to-release-25.11
git switch --create backport-471771-to-release-25.11
git cherry-pick -x 3183e7b33fb88514770c624ad54b45e4cbeb14d6
```
