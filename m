From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-extension-manager: 0.6.3 -> 0.6.5
Date: Mon, 16 Feb 2026 15:56:09 +0000
Message-ID: <461137.c3909242109@nixpkgs.nixlore.dev>
In-Reply-To: <461137@nixpkgs.nixlore.dev>
References: <461137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461137#issuecomment-3909242109
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-461137-to-release-25.11 origin/release-25.11
cd .worktree/backport-461137-to-release-25.11
git switch --create backport-461137-to-release-25.11
git cherry-pick -x 58a652a55f52e30d39fbe54a18125973fdb66e17
```
