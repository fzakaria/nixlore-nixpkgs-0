From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] octomap: fix build with gcc 16
Date: Wed, 23 Sep 2026 23:07:39 +0000
Message-ID: <566300.r5297812984@nixpkgs.nixlore.dev>
In-Reply-To: <566300@nixpkgs.nixlore.dev>
References: <566300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566300#pullrequestreview-5297812984
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for catching this !

I ran a nixpkgs-review of a cherry-pick of this on master, and without surprise everything is still fine:

### `x86_64-linux`

  ✅ 30 packages built:

- octomap
- fcl
- dartsim
- python313Packages.dartsim
- coal
- python313Packages.coal
- pinocchio
- crocoddyl
- mim-solvers
- aligator
- ndcurves
- python314Packages.coal
- python314Packages.example-robot-data
- python314Packages.pinocchio
- python314Packages.crocoddyl
- python314Packages.aligator
- toppra
- python313Packages.pinocchio
- python313Packages.example-robot-data
- python313Packages.ndcurves
- tsid
- python314Packages.tsid
- python314Packages.ndcurves
- python313Packages.crocoddyl
- python313Packages.aligator
- python314Packages.dartsim
- python313Packages.tsid
- python314Packages.mim-solvers
- rtabmap
- python313Packages.mim-solvers

Reviewed-by: nim65s <nim65s@users.noreply.github.com>
