From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colima: 0.9.1 -> 0.10.1
Date: Fri, 27 Feb 2026 14:54:47 +0000
Message-ID: <489209.c3973376094@nixpkgs.nixlore.dev>
In-Reply-To: <489209@nixpkgs.nixlore.dev>
References: <489209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489209#issuecomment-3973376094
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-489209-to-release-25.11 origin/release-25.11
cd .worktree/backport-489209-to-release-25.11
git switch --create backport-489209-to-release-25.11
git cherry-pick -x 3828505ee37d3920a6c7cf7ab7e5661cbd7f304f
```
