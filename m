From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flaresolverr: 3.3.25 -> 3.4.1
Date: Sat, 04 Oct 2025 02:01:08 +0000
Message-ID: <447463.c3367760011@nixpkgs.nixlore.dev>
In-Reply-To: <447463@nixpkgs.nixlore.dev>
References: <447463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447463#issuecomment-3367760011
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-447463-to-release-25.05 origin/release-25.05
cd .worktree/backport-447463-to-release-25.05
git switch --create backport-447463-to-release-25.05
git cherry-pick -x 8f23adc074c363ea8aa873219253aa374e4b6940
```
