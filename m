From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claude-code: 2.1.20 -> 2.1.25
Date: Thu, 05 Feb 2026 16:26:02 +0000
Message-ID: <485358.c3854757836@nixpkgs.nixlore.dev>
In-Reply-To: <485358@nixpkgs.nixlore.dev>
References: <485358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485358#issuecomment-3854757836
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-485358-to-release-25.11 origin/release-25.11
cd .worktree/backport-485358-to-release-25.11
git switch --create backport-485358-to-release-25.11
git cherry-pick -x ddc4f91790e958996696f0e0c4c7a688af98da2f c0149a923f72f3eff6f53b128add08563d4a6fbe 41bff5f204dff9d944e78c4134084ed779012101
```
