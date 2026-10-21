From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: make the vendored botocore prefer the system CA bundle
Date: Wed, 21 Oct 2026 00:59:41 +0000
Message-ID: <576582.c6305336613@nixpkgs.nixlore.dev>
In-Reply-To: <576582@nixpkgs.nixlore.dev>
References: <576582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576582#issuecomment-6305336613
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-576582-to-release-26.05 origin/release-26.05
cd .worktree/backport-576582-to-release-26.05
git switch --create backport-576582-to-release-26.05
git cherry-pick -x 23a59d049dd98b966f791d83e3b8fe1e0ac56352
```
