From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] electron_45: init at 45.2.1
Date: Sun, 01 Nov 2026 02:04:56 +0000
Message-ID: <578912.c6552118016@nixpkgs.nixlore.dev>
In-Reply-To: <578912@nixpkgs.nixlore.dev>
References: <578912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578912#issuecomment-6552118016
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-578912-to-release-26.05 origin/release-26.05
cd .worktree/backport-578912-to-release-26.05
git switch --create backport-578912-to-release-26.05
git cherry-pick -x 81274194a52cc9e639e77a4aea122d40df98843e 938afdc8bd5ed5e4d9abea9ec2e52480e47bda1f 6baf05616445f8459ead5bdb22c5ba225a159bcf 769ce0824dbc851d863106a7ba617c27e5c873a4 3eb41142dc701bee52a291ced8143668bca8ca2f fac4aa97405a1300df57944debe674806326a6d2 89e5d7e6b676b193862a7131df11639c5762340f 8df95b8f79f7add8593c88de6ff1fa790e8db4da
```
