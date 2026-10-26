From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] artalk: 2.10.0 -> 2.10.1
Date: Mon, 26 Oct 2026 05:04:06 +0000
Message-ID: <579078.c6408652806@nixpkgs.nixlore.dev>
In-Reply-To: <579078@nixpkgs.nixlore.dev>
References: <579078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579078#issuecomment-6408652806
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-579078-to-release-26.05 origin/release-26.05
cd .worktree/backport-579078-to-release-26.05
git switch --create backport-579078-to-release-26.05
git cherry-pick -x c6a8af0356ba41b0a298c160fd2c0f4ac526ca9c
```
