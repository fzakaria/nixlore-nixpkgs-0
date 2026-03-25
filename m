From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vikunja, vikunja-desktop: 2.2.0 -> 2.2.2
Date: Wed, 25 Mar 2026 18:55:32 +0000
Message-ID: <503415.c4128993516@nixpkgs.nixlore.dev>
In-Reply-To: <503415@nixpkgs.nixlore.dev>
References: <503415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503415#issuecomment-4128993516
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-503415-to-release-25.11 origin/release-25.11
cd .worktree/backport-503415-to-release-25.11
git switch --create backport-503415-to-release-25.11
git cherry-pick -x 28f9c34b050ff55036c3ecdf6d2ae4a226242c9a ff54986aa8c335a51aeb93d832bb0c50ce2e576e
```
