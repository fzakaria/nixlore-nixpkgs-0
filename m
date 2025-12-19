From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium,chromedriver: 143.0.7499.146 -> 143.0.7499.169
Date: Fri, 19 Dec 2025 12:01:52 +0000
Message-ID: <472207.c3674815591@nixpkgs.nixlore.dev>
In-Reply-To: <472207@nixpkgs.nixlore.dev>
References: <472207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472207#issuecomment-3674815591
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-472207-to-release-25.11 origin/release-25.11
cd .worktree/backport-472207-to-release-25.11
git switch --create backport-472207-to-release-25.11
git cherry-pick -x f0b456eca147e4dda11bc0db360745b430a29d9a
```
