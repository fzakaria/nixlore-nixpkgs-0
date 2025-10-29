From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium,chromedriver: 141.0.7390.122 -> 142.0.7444.59
Date: Wed, 29 Oct 2025 21:13:10 +0000
Message-ID: <456731.c3464068380@nixpkgs.nixlore.dev>
In-Reply-To: <456731@nixpkgs.nixlore.dev>
References: <456731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456731#issuecomment-3464068380
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-456731-to-release-25.05 origin/release-25.05
cd .worktree/backport-456731-to-release-25.05
git switch --create backport-456731-to-release-25.05
git cherry-pick -x 94c9beebbfa424a327c2ffdc0205c8d7914dcf32
```
