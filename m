From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-hass-agent: 14.15.0 -> 14.15.1
Date: Wed, 12 Aug 2026 19:01:15 +0000
Message-ID: <550743.c5271413114@nixpkgs.nixlore.dev>
In-Reply-To: <550743@nixpkgs.nixlore.dev>
References: <550743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550743#issuecomment-5271413114
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-550743-to-release-26.05 origin/release-26.05
cd .worktree/backport-550743-to-release-26.05
git switch --create backport-550743-to-release-26.05
git cherry-pick -x 52d739b263b9be97356ed32ce6f94088ba73e596
```
