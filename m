From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kanidm_1_9: 1.9.2 -> 1.9.3, kanidm_1_8: mark insecure, kanidm_1_7: drop
Date: Thu, 30 Apr 2026 13:33:51 +0000
Message-ID: <514939.c4352895611@nixpkgs.nixlore.dev>
In-Reply-To: <514939@nixpkgs.nixlore.dev>
References: <514939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514939#issuecomment-4352895611
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-514939-to-release-25.11 origin/release-25.11
cd .worktree/backport-514939-to-release-25.11
git switch --create backport-514939-to-release-25.11
git cherry-pick -x 150b07e405ac36f56980bd4721a911cefc599924 a28c101b834daa7bd8eb8ff2315054431320faad 0f7bf7bc18485b8dbd26d5802231f39e8582d7ee
```
