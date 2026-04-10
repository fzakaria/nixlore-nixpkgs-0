From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mattermost: fix override for mattermostLatest and mmctl
Date: Fri, 10 Apr 2026 21:55:25 +0000
Message-ID: <507143.c4227017055@nixpkgs.nixlore.dev>
In-Reply-To: <507143@nixpkgs.nixlore.dev>
References: <507143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507143#issuecomment-4227017055
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-507143-to-release-25.11 origin/release-25.11
cd .worktree/backport-507143-to-release-25.11
git switch --create backport-507143-to-release-25.11
git cherry-pick -x 24773d4f5542e8600df67ca47eec1e354895685d e35c1c8a60b636a4233e1143390d415a2fe204c6 98a974ecb0bf146e065e4098c30ec8c9e7b56f3a e1657ef4f29576148fd2ba0c77e765a9832a6413
```
