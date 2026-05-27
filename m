From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authelia: 4.39.19 -> 4.39.20
Date: Wed, 27 May 2026 18:47:13 +0000
Message-ID: <524462.c4557615731@nixpkgs.nixlore.dev>
In-Reply-To: <524462@nixpkgs.nixlore.dev>
References: <524462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524462#issuecomment-4557615731
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-524462-to-release-25.11 origin/release-25.11
cd .worktree/backport-524462-to-release-25.11
git switch --create backport-524462-to-release-25.11
git cherry-pick -x 85a19d4995ca2f6743e9f4dc383d8ed6362bf6a0
```
