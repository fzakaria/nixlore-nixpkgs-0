From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium,chromedriver: 139.0.7258.154 -> 140.0.7339.80
Date: Wed, 03 Sep 2025 10:05:30 +0000
Message-ID: <439726.c3248580162@nixpkgs.nixlore.dev>
In-Reply-To: <439726@nixpkgs.nixlore.dev>
References: <439726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439726#issuecomment-3248580162
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-439726-to-release-25.05 origin/release-25.05
cd .worktree/backport-439726-to-release-25.05
git switch --create backport-439726-to-release-25.05
git cherry-pick -x f887ecd3780205dfdfe36fdd0ad7427fe23d9508 12a28a2fc11a7508e403aed5be212a3c5a731dcf 6fd7bd76f4866bf2467af23a56bc8c894ca28451
```
