From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: adopt
Date: Fri, 25 Sep 2026 14:13:26 +0000
Message-ID: <566647.c5833856033@nixpkgs.nixlore.dev>
In-Reply-To: <566647@nixpkgs.nixlore.dev>
References: <566647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566647#issuecomment-5833856033
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-566647-to-release-26.05 origin/release-26.05
cd .worktree/backport-566647-to-release-26.05
git switch --create backport-566647-to-release-26.05
git cherry-pick -x 0374e8516dde15e25fb42e2b8a028462643e46cc daa56924a964cc9ed839fdccd2c58258b8b7b1fd c223283a0fe87aeb7d0c6f68703fa8f3bcf5ef26 993aec459e53999b2c5faddef615cf854e21f131 0b671c1738e4064283db0f63ef3f83ba4a533a47 f795f90abf359720024c1c10c13d7e9f5353cc22 b5867509e8e7eaed2d42786140b49dc902ab007d 213ada6d7bb1403b6b1103d8d36fbee484d4c4d5
```
