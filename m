From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msitools: add kanru to maintiners; fix test
Date: Tue, 24 Nov 2026 18:22:22 +0000
Message-ID: <582240.c7140552190@nixpkgs.nixlore.dev>
In-Reply-To: <582240@nixpkgs.nixlore.dev>
References: <582240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582240#issuecomment-7140552190
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-582240-to-release-26.05 origin/release-26.05
cd .worktree/backport-582240-to-release-26.05
git switch --create backport-582240-to-release-26.05
git cherry-pick -x 1211d150dd896e23af24eb107312b60befefb944 40b4aafb0ca87bf1358e9eb1898904dc76500f31
```
