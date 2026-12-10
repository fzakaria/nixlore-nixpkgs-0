From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.docutils: 0.23 -> 0.23.1
Date: Thu, 10 Dec 2026 08:11:12 +0000
Message-ID: <599508.c7579593851@nixpkgs.nixlore.dev>
In-Reply-To: <599508@nixpkgs.nixlore.dev>
References: <599508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599508#issuecomment-7579593851
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.11
git worktree add -d .worktree/backport-599508-to-staging-26.11 origin/staging-26.11
cd .worktree/backport-599508-to-staging-26.11
git switch --create backport-599508-to-staging-26.11
git cherry-pick -x e189f54dc36df1ea980cf69933ba010066d43fc1 44b677f8c090b5cc6f52fa96a42d1f8ca910d102
```
