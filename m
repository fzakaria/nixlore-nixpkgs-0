From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] heroic{,-unwrapped}: 2.19.1 -> 2.20.0; gogdl: 1.2.0 -> 1.2.1; heroic-unwrapped.legendary: 0.20.39 -> 0.20.41
Date: Sat, 21 Feb 2026 20:54:44 +0000
Message-ID: <492615.c3939469935@nixpkgs.nixlore.dev>
In-Reply-To: <492615@nixpkgs.nixlore.dev>
References: <492615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492615#issuecomment-3939469935
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-492615-to-release-25.11 origin/release-25.11
cd .worktree/backport-492615-to-release-25.11
git switch --create backport-492615-to-release-25.11
git cherry-pick -x 8b4c6fdb464fe17a1b60f267b8e4702d3e6b4ff8 0be652727737e7807c838ff21c2169b86a51df30 b354d3888a6fb5dc6469a734d7a158cec101f8e9
```
