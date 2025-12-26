From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ltspice: 26.0.0 -> 26.0.1
Date: Fri, 26 Dec 2025 20:01:56 +0000
Message-ID: <473083.c3693306082@nixpkgs.nixlore.dev>
In-Reply-To: <473083@nixpkgs.nixlore.dev>
References: <473083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473083#issuecomment-3693306082
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-473083-to-release-25.11 origin/release-25.11
cd .worktree/backport-473083-to-release-25.11
git switch --create backport-473083-to-release-25.11
git cherry-pick -x c11f176a3b58aa25dfa7556ba5e78e2f706b8f67
```
