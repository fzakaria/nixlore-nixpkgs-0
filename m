From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/immich: add machine-learning acceleration options
Date: Sun, 31 May 2026 14:43:23 +0000
Message-ID: <516980.rc3330378052@nixpkgs.nixlore.dev>
In-Reply-To: <516980.patch.de8d44337397@nixpkgs.nixlore.dev>
References: <516980@nixpkgs.nixlore.dev> <516980.patch.de8d44337397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516980#discussion_r3330378052
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -198,6 +214,26 @@ in
>          // {
>            default = true;
>          };
> +      acceleration = mkOption {
> +        type = types.nullOr (types.enum [ "rocm" ]);

I am running on cuda and would now be confused how to turn on cuda. Should we also make that an enum?
