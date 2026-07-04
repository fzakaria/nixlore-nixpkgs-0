From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vue-language-server: 3.2.9 -> 3.3.6
Date: Sat, 04 Jul 2026 07:58:32 +0000
Message-ID: <537169.c4881211286@nixpkgs.nixlore.dev>
In-Reply-To: <537169@nixpkgs.nixlore.dev>
References: <537169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537169#issuecomment-4881211286
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-537169-to-release-26.05 origin/release-26.05
cd .worktree/backport-537169-to-release-26.05
git switch --create backport-537169-to-release-26.05
git cherry-pick -x 990f3a5ccaf4fbecdc99c22ecd95764f081de139
```
