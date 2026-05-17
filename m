From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-{web,desktop}: 1.12.14 -> 1.12.18
Date: Sun, 17 May 2026 19:49:50 +0000
Message-ID: <517294.c4472310681@nixpkgs.nixlore.dev>
In-Reply-To: <517294@nixpkgs.nixlore.dev>
References: <517294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517294#issuecomment-4472310681
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-517294-to-release-25.11 origin/release-25.11
cd .worktree/backport-517294-to-release-25.11
git switch --create backport-517294-to-release-25.11
git cherry-pick -x 41f0dc0b5c681cb2442f6af64a0ee9a8cfb6a1cb
```
