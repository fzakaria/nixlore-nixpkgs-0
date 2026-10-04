From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-{desktop,web-unwrapped}: 1.12.29 -> 1.12.30
Date: Sun, 04 Oct 2026 21:17:23 +0000
Message-ID: <569755.c5984476712@nixpkgs.nixlore.dev>
In-Reply-To: <569755@nixpkgs.nixlore.dev>
References: <569755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569755#issuecomment-5984476712
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-569755-to-release-26.05 origin/release-26.05
cd .worktree/backport-569755-to-release-26.05
git switch --create backport-569755-to-release-26.05
git cherry-pick -x f47f86a0ee455d4fffeebe37f78b97944fd9cec5 01210dc2c0d98e78b13967a3af0252d78520ba23
```
