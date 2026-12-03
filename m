From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fromager: 0.104.0 -> 0.105.0
Date: Thu, 03 Dec 2026 00:40:00 +0000
Message-ID: <596666.c7363449349@nixpkgs.nixlore.dev>
In-Reply-To: <596666@nixpkgs.nixlore.dev>
References: <596666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596666#issuecomment-7363449349
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-596666-to-release-26.11 origin/release-26.11
cd .worktree/backport-596666-to-release-26.11
git switch --create backport-596666-to-release-26.11
git cherry-pick -x d5136b7cd61aac6655cd2f5babfa24435d320710
```
