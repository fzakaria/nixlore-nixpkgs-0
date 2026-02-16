From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] busybox: backport some security fixes
Date: Mon, 16 Feb 2026 11:38:30 +0000
Message-ID: <490717.c3908001899@nixpkgs.nixlore.dev>
In-Reply-To: <490717@nixpkgs.nixlore.dev>
References: <490717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490717#issuecomment-3908001899
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-490717-to-release-25.11 origin/release-25.11
cd .worktree/backport-490717-to-release-25.11
git switch --create backport-490717-to-release-25.11
git cherry-pick -x 675a22727f31d0e37a86c1854cfbd163a66d4641 3aa07b8f89138341cedacc7eb49e25ecfa11232a
```
