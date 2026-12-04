From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prosody: change mod_muc default to upstream
Date: Fri, 04 Dec 2026 22:21:21 +0000
Message-ID: <591294.c7425837489@nixpkgs.nixlore.dev>
In-Reply-To: <591294@nixpkgs.nixlore.dev>
References: <591294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591294#issuecomment-7425837489
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-591294-to-release-26.11 origin/release-26.11
cd .worktree/backport-591294-to-release-26.11
git switch --create backport-591294-to-release-26.11
git cherry-pick -x 67dce4b0e5bf28908d6fadd789d56baba2defa95
```
