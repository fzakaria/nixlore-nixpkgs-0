From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman-desktop: 1.23.1 -> 1.26.2
Date: Fri, 10 Apr 2026 04:01:34 +0000
Message-ID: <507978.c4220221606@nixpkgs.nixlore.dev>
In-Reply-To: <507978@nixpkgs.nixlore.dev>
References: <507978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507978#issuecomment-4220221606
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-507978-to-release-25.11 origin/release-25.11
cd .worktree/backport-507978-to-release-25.11
git switch --create backport-507978-to-release-25.11
git cherry-pick -x b24b8e21e2ca365a323d7915d5764b65ee3275f2
```
