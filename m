From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: fix 3.6.1 build on mingw
Date: Thu, 12 Feb 2026 20:40:33 +0000
Message-ID: <489907.c3893280281@nixpkgs.nixlore.dev>
In-Reply-To: <489907@nixpkgs.nixlore.dev>
References: <489907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489907#issuecomment-3893280281
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-489907-to-release-25.11 origin/release-25.11
cd .worktree/backport-489907-to-release-25.11
git switch --create backport-489907-to-release-25.11
git cherry-pick -x 714f328f9496234d0a08c3721c050633b322c4f7
```
