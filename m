From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: prefer P-384 over X25519 and P-256
Date: Fri, 04 Dec 2026 16:52:53 +0000
Message-ID: <597111.c7418098279@nixpkgs.nixlore.dev>
In-Reply-To: <597111@nixpkgs.nixlore.dev>
References: <597111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597111#issuecomment-7418098279
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-597111-to-release-26.05 origin/release-26.05
cd .worktree/backport-597111-to-release-26.05
git switch --create backport-597111-to-release-26.05
git cherry-pick -x aeb32216f4f88185c60a8f7375a4f52ac94c888d
```
