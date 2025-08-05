From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paraview: 5.13.2 -> 6.0.0
Date: Tue, 05 Aug 2025 03:02:36 +0000
Message-ID: <429266.rc2252996812@nixpkgs.nixlore.dev>
In-Reply-To: <429266.patch.6f3bed56f6cc@nixpkgs.nixlore.dev>
References: <429266@nixpkgs.nixlore.dev> <429266.patch.6f3bed56f6cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429266#discussion_r2252996812
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/paraview/default.nix b/pkgs/applications/graphics/paraview/default.nix
> @@ -1,137 +0,0 @@
> [...]
> -        matplotlib
> -        mpi4py
> -      ]
> -    ))
> -  ];
> -
> -  # 23k objects, >4h on a normal build slot
> -  requiredSystemFeatures = [ "big-parallel" ];

I think we need to keep this line since qbisi's build log says 3.5h.
