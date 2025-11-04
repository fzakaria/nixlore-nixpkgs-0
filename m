From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta: defaultCPEParts: accomodate null pname
Date: Tue, 04 Nov 2025 21:57:57 +0000
Message-ID: <458529.c3488153463@nixpkgs.nixlore.dev>
In-Reply-To: <458529@nixpkgs.nixlore.dev>
References: <458529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458529#issuecomment-3488153463
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-458529-to-release-25.05 origin/release-25.05
cd .worktree/backport-458529-to-release-25.05
git switch --create backport-458529-to-release-25.05
git cherry-pick -x 5ffd35a7064449f2aabd5aef0d681b06b3022187
```
