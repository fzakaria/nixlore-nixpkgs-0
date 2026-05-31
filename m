From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exim: 4.99.3 -> 4.99.4
Date: Sun, 31 May 2026 15:00:45 +0000
Message-ID: <525616.c4587083952@nixpkgs.nixlore.dev>
In-Reply-To: <525616@nixpkgs.nixlore.dev>
References: <525616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525616#issuecomment-4587083952
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-525616-to-release-25.11 origin/release-25.11
cd .worktree/backport-525616-to-release-25.11
git switch --create backport-525616-to-release-25.11
git cherry-pick -x 10648d2877b9ab32805bee4690c6dd129c2a8aa1
```
