From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonshine: modernize package
Date: Fri, 11 Sep 2026 12:48:15 +0000
Message-ID: <560431.rc3989256845@nixpkgs.nixlore.dev>
In-Reply-To: <560431@nixpkgs.nixlore.dev>
References: <560431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560431#discussion_r3989256845
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/moonshine.nix b/nixos/modules/services/networking/moonshine.nix
> @@ -174,15 +207,14 @@ in
> [...]
> -        linger = true;
> -        extraGroups = [ "input" ];
> +        UMask = "0077";
>        };
>      };
>    };
> +
> +  meta.maintainers = with lib.maintainers; [

Please just inherit them from the package
