From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feishin: 1.6.0 -> 1.7.0
Date: Mon, 09 Mar 2026 14:53:05 +0000
Message-ID: <498213.c4024352487@nixpkgs.nixlore.dev>
In-Reply-To: <498213@nixpkgs.nixlore.dev>
References: <498213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498213#issuecomment-4024352487
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-498213-to-release-25.11 origin/release-25.11
cd .worktree/backport-498213-to-release-25.11
git switch --create backport-498213-to-release-25.11
git cherry-pick -x 9eda65842a61e2b5d8883dd486a0ac5b08123a1f
```
