From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogup: 0.28.2 -> 0.28.3
Date: Sun, 15 Feb 2026 09:47:57 +0000
Message-ID: <490595.c3904034901@nixpkgs.nixlore.dev>
In-Reply-To: <490595@nixpkgs.nixlore.dev>
References: <490595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490595#issuecomment-3904034901
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-490595-to-release-25.11 origin/release-25.11
cd .worktree/backport-490595-to-release-25.11
git switch --create backport-490595-to-release-25.11
git cherry-pick -x 8aee5faac4112eab01b49c741021bee23f47fa0a
```
