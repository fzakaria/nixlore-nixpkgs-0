From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exiv2: 0.28.7 -> 0.28.8
Date: Tue, 03 Mar 2026 10:37:14 +0000
Message-ID: <495563.c3990130383@nixpkgs.nixlore.dev>
In-Reply-To: <495563@nixpkgs.nixlore.dev>
References: <495563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495563#issuecomment-3990130383
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-495563-to-release-25.11 origin/release-25.11
cd .worktree/backport-495563-to-release-25.11
git switch --create backport-495563-to-release-25.11
git cherry-pick -x 383f43a81280450c9f5e7c33bae3b6dedfe69c7c
```
