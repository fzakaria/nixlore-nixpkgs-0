From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dotnet: august 2025 releases
Date: Sat, 09 Aug 2025 22:32:58 +0000
Message-ID: <431468.c3172149015@nixpkgs.nixlore.dev>
In-Reply-To: <431468@nixpkgs.nixlore.dev>
References: <431468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431468#issuecomment-3172149015
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-431468-to-release-25.05 origin/release-25.05
cd .worktree/backport-431468-to-release-25.05
git switch --create backport-431468-to-release-25.05
git cherry-pick -x 15e0c31db6973e7678650d97a0980232ff605ba4 6ff2be3db6dc074b8c8a10a511f1f0bc0de778e8 51dddde44869ca92ab2044f705ff53607308fd5f 5b8f2fb93b1834af9a0ac3bcc87cdf5cb4716eef 283f9c0ab16f4039f9d93142655fa55bb37dd559
```
