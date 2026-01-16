From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-hypervisor: 49.0 -> 50.0
Date: Fri, 16 Jan 2026 13:02:02 +0000
Message-ID: <472306.c3759933093@nixpkgs.nixlore.dev>
In-Reply-To: <472306@nixpkgs.nixlore.dev>
References: <472306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472306#issuecomment-3759933093
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-472306-to-release-25.11 origin/release-25.11
cd .worktree/backport-472306-to-release-25.11
git switch --create backport-472306-to-release-25.11
git cherry-pick -x 7d7ff0d22e112ad565e4e406714fae33adc02ceb
```
