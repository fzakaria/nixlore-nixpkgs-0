From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lrcget: 2.0.1 -> 2.1.0
Date: Fri, 01 May 2026 18:35:40 +0000
Message-ID: <515548.c4360965248@nixpkgs.nixlore.dev>
In-Reply-To: <515548@nixpkgs.nixlore.dev>
References: <515548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515548#issuecomment-4360965248
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-515548-to-release-25.11 origin/release-25.11
cd .worktree/backport-515548-to-release-25.11
git switch --create backport-515548-to-release-25.11
git cherry-pick -x c5747c49a56c8b3ee177c669a4b54a0dd7798735
```
