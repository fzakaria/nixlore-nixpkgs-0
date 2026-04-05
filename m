From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbox_4_5: 4.5.5 -> 4.5.7
Date: Sun, 05 Apr 2026 22:27:05 +0000
Message-ID: <506562.c4189633357@nixpkgs.nixlore.dev>
In-Reply-To: <506562@nixpkgs.nixlore.dev>
References: <506562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506562#issuecomment-4189633357
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-506562-to-release-25.11 origin/release-25.11
cd .worktree/backport-506562-to-release-25.11
git switch --create backport-506562-to-release-25.11
git cherry-pick -x d88651d80b1eed99ecb09691edf1a63ece9772c7
```
