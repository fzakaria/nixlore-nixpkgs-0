From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: 3.6.2 -> 3.6.3
Date: Fri, 05 Dec 2025 15:09:37 +0000
Message-ID: <467990.c3617304885@nixpkgs.nixlore.dev>
In-Reply-To: <467990@nixpkgs.nixlore.dev>
References: <467990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467990#issuecomment-3617304885
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-467990-to-release-25.11 origin/release-25.11
cd .worktree/backport-467990-to-release-25.11
git switch --create backport-467990-to-release-25.11
git cherry-pick -x f62c98411819d633476ff9e1acf1f8de52fe2081
```
