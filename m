From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] openmpCheckPhaseHook: init
Date: Wed, 08 Jul 2026 08:06:44 +0000
Message-ID: <535725.c4912689375@nixpkgs.nixlore.dev>
In-Reply-To: <535725@nixpkgs.nixlore.dev>
References: <535725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535725#issuecomment-4912689375
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-next-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-next-26.05
git worktree add -d .worktree/backport-535725-to-staging-next-26.05 origin/staging-next-26.05
cd .worktree/backport-535725-to-staging-next-26.05
git switch --create backport-535725-to-staging-next-26.05
git cherry-pick -x 8ff970916b975cfd1b79ff3751061526fe88614b 71fbdd6512fcf27434aa34bbb9a830c1a8a2068b 240ef095c6bc783e437fb69b74442db6219d0e49 559ae88af990e9cc835f791f1fca62283ac574a7 df838c503eaeb72f9a100ccf8e5914fe65a11502 b3944a1e306623cb152573d1aaad9ba569a9d67f ef8b8d8f58919deb3d462416e582dadafe3fb833 d5ae461bf7277e6fcbb5239e4b268ed2792e6ef2 cd137f1c889116425f507d709e709dead46dbcea 576031cf3c432361b33dff42e71ce639518a9219
```
