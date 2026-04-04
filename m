From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] electron{,-bin,-chromedriver}: 38 -> 41
Date: Sat, 04 Apr 2026 10:57:04 +0000
Message-ID: <501642.c4186937902@nixpkgs.nixlore.dev>
In-Reply-To: <501642@nixpkgs.nixlore.dev>
References: <501642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501642#issuecomment-4186937902
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-501642-to-release-25.11 origin/release-25.11
cd .worktree/backport-501642-to-release-25.11
git switch --create backport-501642-to-release-25.11
git cherry-pick -x 8dd5707f79f54149d48e74c3224bedf2e72639a0 463a015cb72906b553e34fa783b36f1d61e13e81 7992dd69bd9918c686e2e63673e3f8a86ee3214a a2c09b4c8254bf88503c9e475c92a4b46eb5e047
```
