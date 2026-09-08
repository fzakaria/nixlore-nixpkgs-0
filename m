From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] talosctl: 1.13.9 -> 1.14.0
Date: Tue, 08 Sep 2026 10:29:49 +0000
Message-ID: <561220.c5583733296@nixpkgs.nixlore.dev>
In-Reply-To: <561220@nixpkgs.nixlore.dev>
References: <561220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561220#issuecomment-5583733296
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-561220-to-release-26.05 origin/release-26.05
cd .worktree/backport-561220-to-release-26.05
git switch --create backport-561220-to-release-26.05
git cherry-pick -x aa1ece530f404e149b7d4f7a415ea3bf5a349c3a
```
