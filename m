From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.mpv-cheatsheet-ng: init at 0.1.0
Date: Sun, 01 Mar 2026 09:18:17 +0000
Message-ID: <490264.c3979557361@nixpkgs.nixlore.dev>
In-Reply-To: <490264@nixpkgs.nixlore.dev>
References: <490264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490264#issuecomment-3979557361
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-490264-to-release-25.11 origin/release-25.11
cd .worktree/backport-490264-to-release-25.11
git switch --create backport-490264-to-release-25.11
git cherry-pick -x c10aa4e32bbf4899eb96c78f942cbd4081e9a786 ed0a5a637c8424fec648c60bf4b6cbbef2df1c20
```
