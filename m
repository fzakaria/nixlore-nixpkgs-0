From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild-ng: do not parse the path part from Flake as a Path
Date: Tue, 23 Sep 2025 20:27:44 +0000
Message-ID: <445188.c3325435416@nixpkgs.nixlore.dev>
In-Reply-To: <445188@nixpkgs.nixlore.dev>
References: <445188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445188#issuecomment-3325435416
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-445188-to-release-25.05 origin/release-25.05
cd .worktree/backport-445188-to-release-25.05
git switch --create backport-445188-to-release-25.05
git cherry-pick -x 76c618ecddf2b7bafc5805282972fa1036717211 08371b385d0c14d5cef07151f67a421ed34b1a41 f5e7824fb3b40bcf3979a7da2064014800a9347d 6b3743ea30f30377c3451ac4b4806aa582e4d7d9
```
