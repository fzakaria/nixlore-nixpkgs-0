From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: add warning for unequal user for immich and postgres
Date: Sun, 05 Jul 2026 20:15:37 +0000
Message-ID: <526259.rc3525568347@nixpkgs.nixlore.dev>
In-Reply-To: <526259.patch.dffc7efe71fc@nixpkgs.nixlore.dev>
References: <526259@nixpkgs.nixlore.dev> <526259.patch.dffc7efe71fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526259#discussion_r3525568347
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -278,6 +278,16 @@ in
>        }
>      ];
>  
> +    warnings =
> +      [ ]

We don't need the empty list here
