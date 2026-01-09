From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ws-butler: avoid `fetchFromSavannah`
Date: Fri, 09 Jan 2026 04:41:25 +0000
Message-ID: <477666.c3727166826@nixpkgs.nixlore.dev>
In-Reply-To: <477666@nixpkgs.nixlore.dev>
References: <477666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477666#issuecomment-3727166826
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-477666-to-release-25.11 origin/release-25.11
cd .worktree/backport-477666-to-release-25.11
git switch --create backport-477666-to-release-25.11
git cherry-pick -x efb7f2ae14222a57f3615c44444e222134287655
```
