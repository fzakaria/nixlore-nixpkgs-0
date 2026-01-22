From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/pinned:update
Date: Thu, 22 Jan 2026 22:36:45 +0000
Message-ID: <480141.c3787085880@nixpkgs.nixlore.dev>
In-Reply-To: <480141@nixpkgs.nixlore.dev>
References: <480141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480141#issuecomment-3787085880
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-480141-to-release-25.11 origin/release-25.11
cd .worktree/backport-480141-to-release-25.11
git switch --create backport-480141-to-release-25.11
git cherry-pick -x d4b8a5ba37f9cbfbe4a491ea71442ba75698664f cd60f55468aef60194f23b36c90a644d5c756c8f 28096cc5e3d8334fbe1845925f000f8c8c5e0aac d99177a3afe613af8a6796ab6eea9e746555ebb5
```
