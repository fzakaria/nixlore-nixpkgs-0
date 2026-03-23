From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claude-code: 2.1.78 -> 2.1.80
Date: Mon, 23 Mar 2026 06:55:09 +0000
Message-ID: <501544.c4108420854@nixpkgs.nixlore.dev>
In-Reply-To: <501544@nixpkgs.nixlore.dev>
References: <501544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501544#issuecomment-4108420854
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-501544-to-release-25.11 origin/release-25.11
cd .worktree/backport-501544-to-release-25.11
git switch --create backport-501544-to-release-25.11
git cherry-pick -x 9cb194a1c385d64cca0b23074e7a0aae50d2ec47 a179a8cbec1c52b369193a9e78a6e6df207658ef 1efa526d33998705901c8ab9273acf00ee608bc2
```
