From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-canary: 0.0.832 -> 0.0.844
Date: Fri, 09 Jan 2026 08:03:38 +0000
Message-ID: <473100.c3727634534@nixpkgs.nixlore.dev>
In-Reply-To: <473100@nixpkgs.nixlore.dev>
References: <473100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473100#issuecomment-3727634534
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-473100-to-release-25.11 origin/release-25.11
cd .worktree/backport-473100-to-release-25.11
git switch --create backport-473100-to-release-25.11
git cherry-pick -x c940169dc23e2c852f11a144fb0b80c0b9b96640
```
