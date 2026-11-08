From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zizmor: use system aws-lc
Date: Sun, 08 Nov 2026 13:13:45 +0000
Message-ID: <584921.c6721939238@nixpkgs.nixlore.dev>
In-Reply-To: <584921@nixpkgs.nixlore.dev>
References: <584921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584921#issuecomment-6721939238
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-584921-to-release-26.05 origin/release-26.05
cd .worktree/backport-584921-to-release-26.05
git switch --create backport-584921-to-release-26.05
git cherry-pick -x eeae8a6c12eee4f0fcbc51db7f1d61087bce79da
```
