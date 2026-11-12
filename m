From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-conduit: 0.10.15 -> 0.10.16
Date: Thu, 12 Nov 2026 10:34:01 +0000
Message-ID: <586417.c6821232616@nixpkgs.nixlore.dev>
In-Reply-To: <586417@nixpkgs.nixlore.dev>
References: <586417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586417#issuecomment-6821232616
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-586417-to-release-26.05 origin/release-26.05
cd .worktree/backport-586417-to-release-26.05
git switch --create backport-586417-to-release-26.05
git cherry-pick -x bc343390fb0362ab2087d9908bf0d8abbc8dc152
```
