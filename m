From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.xmlschema: 4.1.0 -> 4.2.0
Date: Tue, 11 Nov 2025 17:25:16 +0000
Message-ID: <452743.c3517988738@nixpkgs.nixlore.dev>
In-Reply-To: <452743@nixpkgs.nixlore.dev>
References: <452743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452743#issuecomment-3517988738
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-452743-to-release-25.05 origin/release-25.05
cd .worktree/backport-452743-to-release-25.05
git switch --create backport-452743-to-release-25.05
git cherry-pick -x d44056ae07c72ed1b68f3af1709d38193ea3de06 ea9c00b162c441f9ab41f004a1ddc82b5c5c2002
```
