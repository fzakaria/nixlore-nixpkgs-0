From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: 4.6.3 -> 4.6.4
Date: Thu, 26 Feb 2026 17:41:18 +0000
Message-ID: <494377.c3968161371@nixpkgs.nixlore.dev>
In-Reply-To: <494377@nixpkgs.nixlore.dev>
References: <494377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494377#issuecomment-3968161371
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-494377-to-release-25.11 origin/release-25.11
cd .worktree/backport-494377-to-release-25.11
git switch --create backport-494377-to-release-25.11
git cherry-pick -x ca8f86d4820f9e507fdce6d2fe5118924a060132
```
