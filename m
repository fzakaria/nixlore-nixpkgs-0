From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pretalx: fix missing localization files
Date: Thu, 01 Oct 2026 20:58:06 +0000
Message-ID: <569168.c5940401924@nixpkgs.nixlore.dev>
In-Reply-To: <569168@nixpkgs.nixlore.dev>
References: <569168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569168#issuecomment-5940401924
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-569168-to-release-26.05 origin/release-26.05
cd .worktree/backport-569168-to-release-26.05
git switch --create backport-569168-to-release-26.05
git cherry-pick -x b207baacdc6aded971c1e7bc00f1ff2ec5f24036
```
