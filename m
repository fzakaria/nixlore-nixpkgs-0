From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glaze: 6.2.0 -> 7.0.0
Date: Wed, 21 Jan 2026 13:24:27 +0000
Message-ID: <473914.c3778124077@nixpkgs.nixlore.dev>
In-Reply-To: <473914@nixpkgs.nixlore.dev>
References: <473914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473914#issuecomment-3778124077
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-473914-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-473914-to-staging-25.11
git switch --create backport-473914-to-staging-25.11
git cherry-pick -x f9d311b5073dd5df654325dd5a5125580a3b781b
```
