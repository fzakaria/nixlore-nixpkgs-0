From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/geoclue2: RFC 42 compliance
Date: Tue, 04 Aug 2026 20:55:38 +0000
Message-ID: <548689.rc3716117334@nixpkgs.nixlore.dev>
In-Reply-To: <548689.patch.5d430012ea91@nixpkgs.nixlore.dev>
References: <548689@nixpkgs.nixlore.dev> <548689.patch.5d430012ea91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548689#discussion_r3716117334
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
> @@ -7,242 +7,339 @@
> [...]
>          description = ''
> -          Whether to enable Modem-GPS source.
> +          Static location to be used to be used by `static-source`.
>          '';
>        };
>  
> -      enableWifi = lib.mkOption {
> +      enableDemoAgent = lib.mkOption {

Can rename to `demoAgent.enable`
