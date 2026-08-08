From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/river: init, kwm: init at 0.3.0, kwim: init at 0.2.0
Date: Sat, 08 Aug 2026 09:25:11 +0000
Message-ID: <550395.rc3740414335@nixpkgs.nixlore.dev>
In-Reply-To: <550395.patch.f584f3e323f6@nixpkgs.nixlore.dev>
References: <550395@nixpkgs.nixlore.dev> <550395.patch.f584f3e323f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550395#discussion_r3740414335
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/river.nix b/nixos/modules/programs/wayland/river.nix
> @@ -99,5 +83,5 @@ in
>      ]
>    );
>  
> -  meta.maintainers = with lib.maintainers; [ GaetanLepage ];
> +  meta.maintainers = with lib.maintainers; [ yiyu ];

Move this in a separate commit please
