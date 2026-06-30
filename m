From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: 1.0.143 -> 1.0.144
Date: Tue, 30 Jun 2026 08:25:59 +0000
Message-ID: <536401.c4841378274@nixpkgs.nixlore.dev>
In-Reply-To: <536401@nixpkgs.nixlore.dev>
References: <536401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536401#issuecomment-4841378274
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-536401-to-release-25.11 origin/release-25.11
cd .worktree/backport-536401-to-release-25.11
git switch --create backport-536401-to-release-25.11
git cherry-pick -x f9353dfb9fa3ab72a192ef0996b5c74481c3605d
```
