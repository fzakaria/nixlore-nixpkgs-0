From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaction: 2.2.0 -> 2.2.1
Date: Wed, 08 Oct 2025 10:19:49 +0000
Message-ID: <449292.c3380829876@nixpkgs.nixlore.dev>
In-Reply-To: <449292@nixpkgs.nixlore.dev>
References: <449292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449292#issuecomment-3380829876
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-449292-to-release-25.05 origin/release-25.05
cd .worktree/backport-449292-to-release-25.05
git switch --create backport-449292-to-release-25.05
git cherry-pick -x 551496cdbda86e7dca864e4ee01c79d270504b02
```
