From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openssl: 3.0.19 -> 3.0.20, 3.5.5 -> 3.5.6, 3.6.1 -> 3.6.2
Date: Thu, 09 Apr 2026 13:38:59 +0000
Message-ID: <507974.c4214683740@nixpkgs.nixlore.dev>
In-Reply-To: <507974@nixpkgs.nixlore.dev>
References: <507974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507974#issuecomment-4214683740
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-507974-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-507974-to-staging-25.11
git switch --create backport-507974-to-staging-25.11
git cherry-pick -x 782609f5f75089d8f6e47f105fcb71b8a935412d 50e302513acc6ad4c2777f9ef7f6e49455710615 8390a9a137608411c0e3921235f12af37c9819ec
```
