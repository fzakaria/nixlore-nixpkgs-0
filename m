From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentofu: 1.10.3 -> 1.10.4
Date: Thu, 31 Jul 2025 19:47:14 +0000
Message-ID: <429932.c3141155090@nixpkgs.nixlore.dev>
In-Reply-To: <429932@nixpkgs.nixlore.dev>
References: <429932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429932#issuecomment-3141155090
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-429932-to-release-25.05 origin/release-25.05
cd .worktree/backport-429932-to-release-25.05
git switch --create backport-429932-to-release-25.05
git cherry-pick -x 863faffea450813e053f04a3943c3be3856cea4b
```
