From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_4: 4.4.7 -> 4.4.8
Date: Mon, 22 Jun 2026 21:43:25 +0000
Message-ID: <534377.c4773348588@nixpkgs.nixlore.dev>
In-Reply-To: <534377@nixpkgs.nixlore.dev>
References: <534377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534377#issuecomment-4773348588
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-534377-to-release-25.11 origin/release-25.11
cd .worktree/backport-534377-to-release-25.11
git switch --create backport-534377-to-release-25.11
git cherry-pick -x 88c44b00d7fe33692e5c0da0b7f4fad95174a012
```
