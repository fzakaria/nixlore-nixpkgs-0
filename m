From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asciidoctor-with-extensions: 2.0.23 -> 2.0.26
Date: Mon, 24 Nov 2025 13:43:43 +0000
Message-ID: <463913.c3570856420@nixpkgs.nixlore.dev>
In-Reply-To: <463913@nixpkgs.nixlore.dev>
References: <463913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463913#issuecomment-3570856420
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-463913-to-release-25.05 origin/release-25.05
cd .worktree/backport-463913-to-release-25.05
git switch --create backport-463913-to-release-25.05
git cherry-pick -x 93442062257bc2e692f3359cd0acc040384462d1
```
