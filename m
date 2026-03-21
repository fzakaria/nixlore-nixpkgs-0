From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] electron-source.electron_38: remove, electron_38-bin: mark as insecure
Date: Sat, 21 Mar 2026 11:28:53 +0000
Message-ID: <501574.c4103139257@nixpkgs.nixlore.dev>
In-Reply-To: <501574@nixpkgs.nixlore.dev>
References: <501574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501574#issuecomment-4103139257
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-501574-to-release-25.11 origin/release-25.11
cd .worktree/backport-501574-to-release-25.11
git switch --create backport-501574-to-release-25.11
git cherry-pick -x f608680b15d49dcba0d035570d2d5fd2fd29ba36 ed83db8e875340af3219235f0c46f8fc61a0697b 3bc91c181accbd41d77e5b2757cda8cf0c365bc6 c9184bc244f45719fafe64b8d9d8900a23efaa86
```
