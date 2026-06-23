From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mariadb: 10.6.27, 10.11.18, 11.4.12, 11.8.8
Date: Tue, 23 Jun 2026 18:01:51 +0000
Message-ID: <507491.c4782047268@nixpkgs.nixlore.dev>
In-Reply-To: <507491@nixpkgs.nixlore.dev>
References: <507491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507491#issuecomment-4782047268
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-507491-to-release-25.11 origin/release-25.11
cd .worktree/backport-507491-to-release-25.11
git switch --create backport-507491-to-release-25.11
git cherry-pick -x 9ce3ec1b92c7922f57fbecc673c07c3de28df792 88ce9b04e97d22a1a78fd9915d4fd1790d868187 0fe0c7d6ad5fcf6c6ec289c762e77c736938e9e3 542c1f548c14b846768c27f5ec8115b82b087fae
```
