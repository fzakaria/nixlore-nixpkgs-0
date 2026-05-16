From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] open-webui: Add missing datasets dependency for local "transformers" text-to-speech (TTS)
Date: Sat, 16 May 2026 12:47:29 +0000
Message-ID: <509699.c4466890373@nixpkgs.nixlore.dev>
In-Reply-To: <509699@nixpkgs.nixlore.dev>
References: <509699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509699#issuecomment-4466890373
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-509699-to-release-25.11 origin/release-25.11
cd .worktree/backport-509699-to-release-25.11
git switch --create backport-509699-to-release-25.11
git cherry-pick -x b1775fcbbb84c3ffb6e78bf53d30a1714f3c72a1 95f01459d93ffb64e79cc9658aa82dadc08330b3 b13c4240604d351efa6e0e779ba4518b5e1a3776
```
