From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] electron-source.electron_37: remove, electron_37-bin: mark as insecure
Date: Fri, 20 Mar 2026 10:56:23 +0000
Message-ID: <485007.c4097231022@nixpkgs.nixlore.dev>
In-Reply-To: <485007@nixpkgs.nixlore.dev>
References: <485007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485007#issuecomment-4097231022
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-485007-to-release-25.11 origin/release-25.11
cd .worktree/backport-485007-to-release-25.11
git switch --create backport-485007-to-release-25.11
git cherry-pick -x 4fb0462eccd53802e61d6b0dc70e7d98cc06d167 a5e2216939997707d4cba8ba55b69820dd388fc9 307ac883a4598d300e132293d3c13da78b7410cc 6a1e96ddafdbe8aa2c9fc7661d069d8b1d58e572
```
