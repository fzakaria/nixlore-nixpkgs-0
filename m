From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.uosc-danmaku: init at 2.0.0
Date: Wed, 28 Jan 2026 00:25:26 +0000
Message-ID: <483731.c3808254996@nixpkgs.nixlore.dev>
In-Reply-To: <483731@nixpkgs.nixlore.dev>
References: <483731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483731#issuecomment-3808254996
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-483731-to-release-25.11 origin/release-25.11
cd .worktree/backport-483731-to-release-25.11
git switch --create backport-483731-to-release-25.11
git cherry-pick -x 45bcd8e3f2bcb24a23833409105e019eb373f7f0
```
