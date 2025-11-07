From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] apple-sdk_26: init at 26.0
Date: Fri, 07 Nov 2025 18:56:08 +0000
Message-ID: <454747.c3504299054@nixpkgs.nixlore.dev>
In-Reply-To: <454747@nixpkgs.nixlore.dev>
References: <454747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454747#issuecomment-3504299054
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-454747-to-release-25.05 origin/release-25.05
cd .worktree/backport-454747-to-release-25.05
git switch --create backport-454747-to-release-25.05
git cherry-pick -x 088c4adc0a13161783e524c6891eb68da02d3b3d 23c079624b7cfe8f5e2de96be272d6dba8b94f41 e2734c5d78e0a1b7efc0d4615cf312db29fe7623 fbc33babd6daeab7b227ce2c6215600d2e08e0a3 e7e541877fcce8e2cfedeec174d99525e657c81f
```
