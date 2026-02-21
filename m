From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mautrix-signal: 26.01 -> 26.02
Date: Sat, 21 Feb 2026 13:35:03 +0000
Message-ID: <491150.c3938789115@nixpkgs.nixlore.dev>
In-Reply-To: <491150@nixpkgs.nixlore.dev>
References: <491150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491150#issuecomment-3938789115
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-491150-to-release-25.11 origin/release-25.11
cd .worktree/backport-491150-to-release-25.11
git switch --create backport-491150-to-release-25.11
git cherry-pick -x 21b2e9e8b989d21007a3c31677f4947c5e2e79e6 ea809ca8196de10012438e608ba49c14b8530c73
```
