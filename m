From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] librechat: 0.8.0 -> 0.8.4
Date: Sun, 15 Mar 2026 19:08:15 +0000
Message-ID: <497688.rc2937206466@nixpkgs.nixlore.dev>
In-Reply-To: <497688.rc2900491024@nixpkgs.nixlore.dev>
References: <497688@nixpkgs.nixlore.dev> <497688.rc2900491024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497688#discussion_r2937206466
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/librechat.nix b/nixos/modules/services/web-apps/librechat.nix
> @@ -120,9 +129,11 @@ in
>        type = lib.types.submodule {
>          freeformType = format.type;
>        };
> -      default = { };
> +      default = {
> +        version = "1.2.1";
> +      };

I think having this at a reasonable default (which this is) is ok.
