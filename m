From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-greeter: apply upstream patch for security hardening
Date: Tue, 31 Mar 2026 12:35:14 +0000
Message-ID: <499524.c4162326992@nixpkgs.nixlore.dev>
In-Reply-To: <499524@nixpkgs.nixlore.dev>
References: <499524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499524#issuecomment-4162326992
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-499524-to-release-25.11 origin/release-25.11
cd .worktree/backport-499524-to-release-25.11
git switch --create backport-499524-to-release-25.11
git cherry-pick -x 64db9dd59be49b07d88409084dd94c1cf34b5097
```
