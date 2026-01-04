From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freerpd: SLD2 -> SDL3, Option for UWAC, 3.18.0 -> 3.19.1, add updateScript, Assign maintainer
Date: Sun, 04 Jan 2026 03:34:03 +0000
Message-ID: <469210.c3707586499@nixpkgs.nixlore.dev>
In-Reply-To: <469210@nixpkgs.nixlore.dev>
References: <469210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469210#issuecomment-3707586499
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-469210-to-release-25.11 origin/release-25.11
cd .worktree/backport-469210-to-release-25.11
git switch --create backport-469210-to-release-25.11
git cherry-pick -x 413b9b11c27dcd3bf2a801f026cc8f38dc866f9b 27bd47bd5ba3885b701fe5b290c5070b87f2a49b 045fecff99630ec381f8c271356aa04ac622c64e 443f2e7234147583ecbfbcf754f2697e8280a479 ba7989a483eb91a5d677410080b68bb45618ed6d 2ad6ddaa962924df3bbdacca2f414fb98f113111
```
