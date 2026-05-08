From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft-edge: 147.0.3912.60 -> 147.0.3912.98
Date: Fri, 08 May 2026 12:22:46 +0000
Message-ID: <515813.c4406361165@nixpkgs.nixlore.dev>
In-Reply-To: <515813@nixpkgs.nixlore.dev>
References: <515813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515813#issuecomment-4406361165
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-515813-to-release-25.11 origin/release-25.11
cd .worktree/backport-515813-to-release-25.11
git switch --create backport-515813-to-release-25.11
git cherry-pick -x 78a57646bb71fb04ffefa964012f3049d0a237ae
```
