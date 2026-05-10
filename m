From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotify: bump
Date: Sun, 10 May 2026 13:39:16 +0000
Message-ID: <517695.c4415425549@nixpkgs.nixlore.dev>
In-Reply-To: <517695@nixpkgs.nixlore.dev>
References: <517695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517695#issuecomment-4415425549
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-517695-to-release-25.11 origin/release-25.11
cd .worktree/backport-517695-to-release-25.11
git switch --create backport-517695-to-release-25.11
git cherry-pick -x 00148f722d6c0d912ae1398292ca5915d99be9b5 19a404dbde3fe0fcb28f6469455f982d554d196f
```
