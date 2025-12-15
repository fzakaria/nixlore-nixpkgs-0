From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama-cpu: 0.13.2 -> 0.13.3
Date: Mon, 15 Dec 2025 13:49:56 +0000
Message-ID: <470044.c3655752863@nixpkgs.nixlore.dev>
In-Reply-To: <470044@nixpkgs.nixlore.dev>
References: <470044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470044#issuecomment-3655752863
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-470044-to-release-25.11 origin/release-25.11
cd .worktree/backport-470044-to-release-25.11
git switch --create backport-470044-to-release-25.11
git cherry-pick -x a1c0c97bd3a005823b3ecfd49a3198a2a22f1768
```
